(() => {
  "use strict";

  const stage = document.querySelector("#ice-stage");
  const canvas = document.querySelector("#crystal-canvas");
  const fallback = document.querySelector("#stage-fallback");
  const dustLayer = document.querySelector("#ice-dust");
  const cursorLabel = document.querySelector("#cursor-label");
  const phaseName = document.querySelector("#phase-name");
  const phaseValue = document.querySelector("#phase-value");
  const orbitMeter = document.querySelector("#polish-meter");
  const interactionHint = document.querySelector("#interaction-hint");
  const reducedMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
  const ringTextureSize = { width: 4096, height: 256 };
  const ringBandHeight = 0.58;
  const ringZTiltLimit = (10 * Math.PI) / 180;
  const ringZInteractionLimit = ringZTiltLimit - 0.014;

  function initMechanicalCard() {
    const card = document.querySelector(".project--mechanical");
    if (!card) return;

    const canHover = window.matchMedia("(hover: hover) and (pointer: fine)").matches;

    card.addEventListener("click", (event) => {
      if (event.target.closest("a")) return;
      if (!canHover) card.classList.toggle("is-expanded");
    });

    card.addEventListener("keydown", (event) => {
      if (event.target !== card) return;
      if (event.key === "Enter" || event.key === " ") {
        event.preventDefault();
        card.classList.toggle("is-expanded");
      }
      if (event.key === "Escape") {
        card.classList.remove("is-expanded");
        card.blur();
      }
    });

    document.addEventListener("click", (event) => {
      if (!canHover && !card.contains(event.target)) {
        card.classList.remove("is-expanded");
      }
    });
  }

  function createIceDust() {
    if (!dustLayer || reducedMotion) return;

    const dust = document.createDocumentFragment();
    for (let index = 0; index < 34; index += 1) {
      const particle = document.createElement("span");
      const size = 1 + Math.random() * 3.8;
      particle.style.setProperty("--x", `${Math.random() * 100}%`);
      particle.style.setProperty("--y", `${Math.random() * 100}%`);
      particle.style.setProperty("--size", `${size.toFixed(2)}px`);
      particle.style.setProperty("--opacity", (0.16 + Math.random() * 0.54).toFixed(2));
      particle.style.setProperty("--duration", `${4 + Math.random() * 8}s`);
      particle.style.setProperty("--delay", `${-Math.random() * 10}s`);
      particle.style.setProperty("--drift-x", `${-16 + Math.random() * 32}px`);
      particle.style.setProperty("--drift-y", `${-18 + Math.random() * 22}px`);
      dust.appendChild(particle);
    }
    dustLayer.appendChild(dust);
  }

  function updateClock() {
    const clock = document.querySelector("#local-time");
    if (!clock) return;

    const formatter = new Intl.DateTimeFormat("en-GB", {
      timeZone: "Asia/Shanghai",
      hour: "2-digit",
      minute: "2-digit",
      second: "2-digit",
      hourCycle: "h23",
    });
    clock.textContent = `${formatter.format(new Date())} CST`;
  }

  const ringVertexShaderSource = `
    precision highp float;

    attribute vec3 aPosition;
    attribute vec2 aUv;

    uniform float uRingScale;
    uniform float uAspect;
    uniform float uTiltX;
    uniform float uTiltZ;

    varying vec2 vUv;
    varying float vFacing;

    vec3 rotateX(vec3 point, float angle) {
      float cosine = cos(angle);
      float sine = sin(angle);
      return vec3(point.x, point.y * cosine - point.z * sine, point.y * sine + point.z * cosine);
    }

    vec3 rotateZ(vec3 point, float angle) {
      float cosine = cos(angle);
      float sine = sin(angle);
      return vec3(point.x * cosine - point.y * sine, point.x * sine + point.y * cosine, point.z);
    }

    void main() {
      vec3 localNormal = normalize(vec3(aPosition.x, 0.0, aPosition.z));
      vec3 worldPosition = rotateZ(rotateX(aPosition, uTiltX), uTiltZ);
      vec3 worldNormal = normalize(rotateZ(rotateX(localNormal, uTiltX), uTiltZ));

      vUv = aUv;
      vFacing = worldNormal.z;
      gl_Position = vec4(worldPosition.x * uRingScale / uAspect, worldPosition.y * uRingScale, 0.0, 1.0);
    }
  `;

  const ringFragmentShaderSource = `
    precision highp float;

    uniform sampler2D uRingTexture;
    uniform float uRingPass;
    uniform float uRingOffset;

    varying vec2 vUv;
    varying float vFacing;

    float randomValue(vec2 point) {
      return fract(sin(dot(point, vec2(127.1, 311.7))) * 43758.5453123);
    }

    float textAlpha(vec2 coordinate) {
      return texture2D(uRingTexture, vec2(fract(coordinate.x + uRingOffset), clamp(coordinate.y, 0.0, 1.0))).a;
    }

    void main() {
      if (uRingPass > 0.5 && vFacing <= 0.0) discard;
      if (uRingPass < 0.5 && vFacing >= 0.0) discard;

      float focus = smoothstep(0.02, 0.58, vFacing);
      float blurRadius = vFacing > 0.0
        ? mix(12.0, 0.12, focus)
        : mix(0.75, 1.8, smoothstep(-1.0, 0.0, vFacing));
      vec2 offset = vec2(1.0 / 4096.0, 1.0 / 256.0) * blurRadius;
      vec2 diagonal = offset * 0.72;

      float sampledAlpha = textAlpha(vUv) * 0.4;
      sampledAlpha += textAlpha(vUv + vec2(offset.x, 0.0)) * 0.1;
      sampledAlpha += textAlpha(vUv - vec2(offset.x, 0.0)) * 0.1;
      sampledAlpha += textAlpha(vUv + vec2(0.0, offset.y)) * 0.1;
      sampledAlpha += textAlpha(vUv - vec2(0.0, offset.y)) * 0.1;
      sampledAlpha += textAlpha(vUv + diagonal) * 0.05;
      sampledAlpha += textAlpha(vUv - diagonal) * 0.05;
      sampledAlpha += textAlpha(vUv + vec2(diagonal.x, -diagonal.y)) * 0.05;
      sampledAlpha += textAlpha(vUv + vec2(-diagonal.x, diagonal.y)) * 0.05;

      float grain = randomValue(floor(gl_FragCoord.xy));
      float presence;
      if (vFacing > 0.0) {
        presence = smoothstep(0.0, 0.42, vFacing + (grain - 0.5) * 0.16);
      } else {
        float dotDistance = length(fract(gl_FragCoord.xy * 0.5) - 0.5);
        float halftoneDot = 1.0 - smoothstep(0.12, 0.32, dotDistance);
        presence = 0.56 + halftoneDot * 0.14 + smoothstep(-1.0, -0.2, vFacing) * 0.04;
      }

      float alpha = sampledAlpha * presence;
      if (alpha < 0.012) discard;

      float clarity = smoothstep(0.12, 0.76, vFacing);
      vec3 deepInk = vec3(0.059, 0.298, 0.361);
      vec3 frost = vec3(0.59, 0.73, 0.77);
      vec3 color = mix(frost, deepInk, clarity);
      if (vFacing < 0.0) color = mix(frost, deepInk, mix(0.12, 0.18, smoothstep(-1.0, 0.0, vFacing)));

      gl_FragColor = vec4(color, clamp(alpha, 0.0, 0.99));
    }
  `;

  const modelVertexShaderSource = `
    precision highp float;

    attribute vec3 aPosition;
    attribute vec3 aNormal;

    uniform float uAspect;
    uniform float uScale;
    uniform float uRotationX;
    uniform float uRotationY;
    uniform float uRotationZ;
    uniform float uKick;

    varying vec3 vNormal;

    vec3 rotateX(vec3 point, float angle) {
      float cosine = cos(angle);
      float sine = sin(angle);
      return vec3(point.x, point.y * cosine - point.z * sine, point.y * sine + point.z * cosine);
    }

    vec3 rotateY(vec3 point, float angle) {
      float cosine = cos(angle);
      float sine = sin(angle);
      return vec3(point.x * cosine + point.z * sine, point.y, -point.x * sine + point.z * cosine);
    }

    vec3 rotateZ(vec3 point, float angle) {
      float cosine = cos(angle);
      float sine = sin(angle);
      return vec3(point.x * cosine - point.y * sine, point.x * sine + point.y * cosine, point.z);
    }

    vec3 posePoint(vec3 point, float progress) {
      float greetingSpin = sin(progress * 6.2831853) * 0.34;
      point = rotateY(point, uRotationY + greetingSpin);
      point = rotateX(point, uRotationX);
      point = rotateZ(point, uRotationZ + sin(progress * 6.2831853) * 0.1);
      point.y += sin(progress * 3.14159265) * 0.15;
      return point * uScale;
    }

    void main() {
      float progress = clamp(uKick, 0.0, 1.0);
      vec3 point = posePoint(aPosition, progress);
      float greetingSpin = sin(progress * 6.2831853) * 0.34;
      vec3 normal = rotateY(aNormal, uRotationY + greetingSpin);
      normal = rotateX(normal, uRotationX);
      normal = rotateZ(normal, uRotationZ + sin(progress * 6.2831853) * 0.1);

      vNormal = normalize(normal);
      gl_Position = vec4(point.x / uAspect, point.y, point.z * 0.06, 1.0);
    }
  `;

  const modelFragmentShaderSource = `
    precision highp float;

    varying vec3 vNormal;

    void main() {
      vec3 normal = normalize(vNormal);
      vec3 lightDirection = normalize(vec3(-0.38, 0.58, 0.72));
      float diffuse = 0.38 + 0.62 * max(dot(normal, lightDirection), 0.0);
      float highlight = pow(max(dot(reflect(-lightDirection, normal), vec3(0.0, 0.0, 1.0)), 0.0), 16.0);

      vec3 color = vec3(0.022, 0.052, 0.064) * diffuse;
      color += vec3(0.19, 0.32, 0.36) * highlight * 0.58;

      if (abs(normal.x) > 0.5) {
        float side = normal.x * 0.5 + 0.5;
        vec3 prismEdge = mix(vec3(0.72, 0.18, 0.1), vec3(0.08, 0.24, 0.76), side);
        color += prismEdge * 0.18;
      }
      if (abs(normal.y) > 0.5) {
        color += vec3(0.08, 0.14, 0.15) * 0.5;
      }

      gl_FragColor = vec4(color, 1.0);
    }
  `;

  function createRingGeometry() {
    const segments = 224;
    const radius = ((ringTextureSize.width / ringTextureSize.height) * ringBandHeight) / (Math.PI * 2);
    const positions = [];
    const textureCoordinates = [];

    function addVertex(index, isTop) {
      const angle = -Math.PI + (index / segments) * Math.PI * 2;
      positions.push(
        Math.sin(angle) * radius,
        isTop ? ringBandHeight / 2 : -ringBandHeight / 2,
        Math.cos(angle) * radius
      );
      textureCoordinates.push(index / segments, isTop ? 1 : 0);
    }

    for (let index = 0; index < segments; index += 1) {
      addVertex(index, false);
      addVertex(index, true);
      addVertex(index + 1, false);
      addVertex(index + 1, false);
      addVertex(index, true);
      addVertex(index + 1, true);
    }

    return { positions, textureCoordinates, radius };
  }

  function paintRingWordmark(textureCanvas) {
    const drawingContext = textureCanvas.getContext("2d");
    const phrase = "LIN YU® · CREATIVE DEVELOPER · ";
    let fontSize = 158;
    const maximumWidth = ringTextureSize.width - 220;

    drawingContext.clearRect(0, 0, ringTextureSize.width, ringTextureSize.height);
    drawingContext.font = `500 ${fontSize}px "Unbounded", "Arial Black", sans-serif`;
    let phraseWidth = drawingContext.measureText(phrase).width;
    if (phraseWidth > maximumWidth) {
      fontSize *= maximumWidth / phraseWidth;
      drawingContext.font = `500 ${fontSize}px "Unbounded", "Arial Black", sans-serif`;
      phraseWidth = drawingContext.measureText(phrase).width;
    }

    const preferredGap = fontSize * 0.46;
    const repeatCount = Math.max(1, Math.round(ringTextureSize.width / (phraseWidth + preferredGap)));
    const gap = (ringTextureSize.width - repeatCount * phraseWidth) / repeatCount;
    drawingContext.fillStyle = "#ffffff";
    drawingContext.textAlign = "left";
    drawingContext.textBaseline = "middle";

    for (let index = 0; index < repeatCount; index += 1) {
      drawingContext.fillText(
        phrase,
        index * (phraseWidth + gap) + gap * 0.5,
        ringTextureSize.height * 0.515
      );
    }
  }

  function createSmileyModel() {
    const positions = [];
    const normals = [];
    const extrusionDepth = 0.13;

    function addTriangle(first, second, third, firstNormal, secondNormal, thirdNormal) {
      positions.push(...first, ...second, ...third);
      normals.push(...firstNormal, ...secondNormal, ...thirdNormal);
    }

    function addQuad(first, second, third, fourth, firstNormal, secondNormal, thirdNormal, fourthNormal) {
      addTriangle(first, second, third, firstNormal, secondNormal, thirdNormal);
      addTriangle(first, third, fourth, firstNormal, thirdNormal, fourthNormal);
    }

    function addCurvedArc(startAngle, endAngle, innerRadius, outerRadius, segments) {
      const frontNormal = [0, 0, 1];
      const backNormal = [0, 0, -1];

      for (let index = 0; index < segments; index += 1) {
        const angleA = startAngle + ((endAngle - startAngle) * index) / segments;
        const angleB = startAngle + ((endAngle - startAngle) * (index + 1)) / segments;
        const cosineA = Math.cos(angleA);
        const sineA = Math.sin(angleA);
        const cosineB = Math.cos(angleB);
        const sineB = Math.sin(angleB);
        const innerA = [cosineA * innerRadius, sineA * innerRadius, extrusionDepth];
        const outerA = [cosineA * outerRadius, sineA * outerRadius, extrusionDepth];
        const innerB = [cosineB * innerRadius, sineB * innerRadius, extrusionDepth];
        const outerB = [cosineB * outerRadius, sineB * outerRadius, extrusionDepth];

        addQuad(innerA, outerA, outerB, innerB, frontNormal, frontNormal, frontNormal, frontNormal);
        addQuad(
          [innerA[0], innerA[1], 0],
          [innerB[0], innerB[1], 0],
          [outerB[0], outerB[1], 0],
          [outerA[0], outerA[1], 0],
          backNormal,
          backNormal,
          backNormal,
          backNormal
        );

        const outerNormalA = [cosineA, sineA, 0];
        const outerNormalB = [cosineB, sineB, 0];
        addQuad(
          [outerA[0], outerA[1], 0],
          [outerB[0], outerB[1], 0],
          outerB,
          outerA,
          outerNormalA,
          outerNormalB,
          outerNormalB,
          outerNormalA
        );

        const innerNormalA = [-cosineA, -sineA, 0];
        const innerNormalB = [-cosineB, -sineB, 0];
        addQuad(
          [innerA[0], innerA[1], 0],
          innerA,
          innerB,
          [innerB[0], innerB[1], 0],
          innerNormalA,
          innerNormalA,
          innerNormalB,
          innerNormalB
        );
      }

      const startCosine = Math.cos(startAngle);
      const startSine = Math.sin(startAngle);
      const endCosine = Math.cos(endAngle);
      const endSine = Math.sin(endAngle);
      addQuad(
        [startCosine * innerRadius, startSine * innerRadius, 0],
        [startCosine * innerRadius, startSine * innerRadius, extrusionDepth],
        [startCosine * outerRadius, startSine * outerRadius, extrusionDepth],
        [startCosine * outerRadius, startSine * outerRadius, 0],
        [startSine, -startCosine, 0],
        [startSine, -startCosine, 0],
        [startSine, -startCosine, 0],
        [startSine, -startCosine, 0]
      );
      addQuad(
        [endCosine * innerRadius, endSine * innerRadius, 0],
        [endCosine * outerRadius, endSine * outerRadius, 0],
        [endCosine * outerRadius, endSine * outerRadius, extrusionDepth],
        [endCosine * innerRadius, endSine * innerRadius, extrusionDepth],
        [-endSine, endCosine, 0],
        [-endSine, endCosine, 0],
        [-endSine, endCosine, 0],
        [-endSine, endCosine, 0]
      );
    }

    function addBox(centerX, centerY, width, height, depth) {
      const left = centerX - width / 2;
      const right = centerX + width / 2;
      const bottom = centerY - height / 2;
      const top = centerY + height / 2;
      const front = depth;
      const back = 0;
      const frontNormal = [0, 0, 1];
      const backNormal = [0, 0, -1];

      addQuad(
        [left, bottom, front],
        [right, bottom, front],
        [right, top, front],
        [left, top, front],
        frontNormal,
        frontNormal,
        frontNormal,
        frontNormal
      );
      addQuad(
        [left, bottom, back],
        [left, top, back],
        [right, top, back],
        [right, bottom, back],
        backNormal,
        backNormal,
        backNormal,
        backNormal
      );
      addQuad([right, bottom, back], [right, top, back], [right, top, front], [right, bottom, front], [1, 0, 0], [1, 0, 0], [1, 0, 0], [1, 0, 0]);
      addQuad([left, bottom, front], [left, top, front], [left, top, back], [left, bottom, back], [-1, 0, 0], [-1, 0, 0], [-1, 0, 0], [-1, 0, 0]);
      addQuad([left, top, back], [left, top, front], [right, top, front], [right, top, back], [0, 1, 0], [0, 1, 0], [0, 1, 0], [0, 1, 0]);
      addQuad([left, bottom, back], [right, bottom, back], [right, bottom, front], [left, bottom, front], [0, -1, 0], [0, -1, 0], [0, -1, 0], [0, -1, 0]);
    }

    const sourceHeight = 626;
    const upperOuterRadius = 250 / sourceHeight;
    const upperInnerRadius = 212 / sourceHeight;
    const lowerOuterRadius = 214 / sourceHeight;
    const lowerInnerRadius = 175 / sourceHeight;

    addCurvedArc(0, Math.PI, upperInnerRadius, upperOuterRadius, 128);
    addCurvedArc(Math.PI, Math.PI * 2, lowerInnerRadius, lowerOuterRadius, 112);
    addBox(-0.108, 0.062, 34 / sourceHeight, 112.5 / sourceHeight, extrusionDepth);
    addBox(0.108, 0.062, 34 / sourceHeight, 112.5 / sourceHeight, extrusionDepth);

    return { positions, normals, vertexCount: positions.length / 3 };
  }

  function compileShader(context, type, source) {
    const shader = context.createShader(type);
    context.shaderSource(shader, source);
    context.compileShader(shader);
    if (!context.getShaderParameter(shader, context.COMPILE_STATUS)) {
      const message = context.getShaderInfoLog(shader);
      context.deleteShader(shader);
      throw new Error(`Shader compilation failed: ${message}`);
    }
    return shader;
  }

  function createProgram(context, vertexSource, fragmentSource) {
    const vertexShader = compileShader(context, context.VERTEX_SHADER, vertexSource);
    const fragmentShader = compileShader(context, context.FRAGMENT_SHADER, fragmentSource);
    const program = context.createProgram();
    context.attachShader(program, vertexShader);
    context.attachShader(program, fragmentShader);
    context.linkProgram(program);
    context.deleteShader(vertexShader);
    context.deleteShader(fragmentShader);
    if (!context.getProgramParameter(program, context.LINK_STATUS)) {
      const message = context.getProgramInfoLog(program);
      context.deleteProgram(program);
      throw new Error(`Shader program failed to link: ${message}`);
    }
    return program;
  }

  function createBuffer(context, values) {
    const buffer = context.createBuffer();
    context.bindBuffer(context.ARRAY_BUFFER, buffer);
    context.bufferData(context.ARRAY_BUFFER, new Float32Array(values), context.STATIC_DRAW);
    return buffer;
  }

  function mountOrbit() {
    let context;
    try {
      context = canvas.getContext("webgl", {
        alpha: true,
        antialias: true,
        premultipliedAlpha: false,
        powerPreference: "high-performance",
      });
    } catch {
      context = null;
    }

    if (!context) {
      canvas.hidden = true;
      fallback.hidden = false;
      interactionHint.textContent = "静态笑脸模式";
      return;
    }

    const ringProgram = createProgram(context, ringVertexShaderSource, ringFragmentShaderSource);
    const ringGeometry = createRingGeometry();
    const ringPositionBuffer = createBuffer(context, ringGeometry.positions);
    const ringUvBuffer = createBuffer(context, ringGeometry.textureCoordinates);
    const ringAttributes = {
      position: context.getAttribLocation(ringProgram, "aPosition"),
      uv: context.getAttribLocation(ringProgram, "aUv"),
    };
    const ringUniformNames = [
      "uRingScale", "uAspect", "uTiltX", "uTiltZ",
      "uRingTexture", "uRingPass", "uRingOffset",
    ];
    const ringUniforms = Object.fromEntries(
      ringUniformNames.map((name) => [name, context.getUniformLocation(ringProgram, name)])
    );

    const ringTextureCanvas = document.createElement("canvas");
    ringTextureCanvas.width = ringTextureSize.width;
    ringTextureCanvas.height = ringTextureSize.height;
    const ringTexture = context.createTexture();

    function uploadRingTexture() {
      paintRingWordmark(ringTextureCanvas);
      context.bindTexture(context.TEXTURE_2D, ringTexture);
      context.pixelStorei(context.UNPACK_FLIP_Y_WEBGL, true);
      context.texParameteri(context.TEXTURE_2D, context.TEXTURE_WRAP_S, context.REPEAT);
      context.texParameteri(context.TEXTURE_2D, context.TEXTURE_WRAP_T, context.CLAMP_TO_EDGE);
      context.texParameteri(context.TEXTURE_2D, context.TEXTURE_MIN_FILTER, context.LINEAR_MIPMAP_LINEAR);
      context.texParameteri(context.TEXTURE_2D, context.TEXTURE_MAG_FILTER, context.LINEAR);
      context.texImage2D(
        context.TEXTURE_2D,
        0,
        context.RGBA,
        context.RGBA,
        context.UNSIGNED_BYTE,
        ringTextureCanvas
      );
      context.generateMipmap(context.TEXTURE_2D);
    }

    uploadRingTexture();
    if (document.fonts?.load) {
      document.fonts.load('500 158px "Unbounded"').then(uploadRingTexture).catch(() => {});
    }

    const poseUniformNames = ["uAspect", "uScale", "uRotationX", "uRotationY", "uRotationZ", "uKick"];
    const modelProgram = createProgram(context, modelVertexShaderSource, modelFragmentShaderSource);
    const smileyModel = createSmileyModel();
    const modelPositionBuffer = createBuffer(context, smileyModel.positions);
    const modelNormalBuffer = createBuffer(context, smileyModel.normals);
    const modelAttributes = {
      position: context.getAttribLocation(modelProgram, "aPosition"),
      normal: context.getAttribLocation(modelProgram, "aNormal"),
    };
    const modelUniforms = Object.fromEntries(
      poseUniformNames.map((name) => [name, context.getUniformLocation(modelProgram, name)])
    );

    function bindAttribute(location, buffer, size) {
      if (location < 0) return;
      context.bindBuffer(context.ARRAY_BUFFER, buffer);
      context.enableVertexAttribArray(location);
      context.vertexAttribPointer(location, size, context.FLOAT, false, 0, 0);
    }

    const state = {
      ringOffset: 0,
      ringVelocity: 0,
      ringSelfAngle: -0.008,
      ringZOffset: 0,
      ringZTarget: 0,
      ringZVelocity: 0,
      ringPitchOffset: 0,
      ringPitchTarget: 0,
      ringPitchVelocity: 0,
      motionMode: "",
      dragging: false,
      pointerId: null,
      lastPointerX: 0,
      lastPointerY: 0,
      dragDistance: 0,
      downTime: 0,
      modelRotationX: 0,
      modelRotationY: 0,
      modelRotationZ: 0,
      modelTargetRotationX: 0,
      modelTargetRotationY: 0,
      modelTargetRotationZ: 0,
      modelVelocityX: 0,
      modelVelocityY: 0,
      modelVelocityZ: 0,
      modelReturnDelay: 0,
      modelReturning: false,
      smileyKick: -1,
      lastFrame: performance.now(),
    };

    function getRingLayout(aspect) {
      const narrowLayout = aspect < 0.9;
      const fitFactor = narrowLayout ? 0.9 : 0.98;
      return {
        ringScale: Math.min((fitFactor * aspect) / ringGeometry.radius, 1.46),
        tiltX: narrowLayout ? 0.22 : 0.18,
        tiltZ: 0,
      };
    }

    function drawRing(pass) {
      const aspect = canvas.width / canvas.height;
      const layout = getRingLayout(aspect);
      context.useProgram(ringProgram);
      bindAttribute(ringAttributes.position, ringPositionBuffer, 3);
      bindAttribute(ringAttributes.uv, ringUvBuffer, 2);
      context.uniform1f(ringUniforms.uRingScale, layout.ringScale);
      context.uniform1f(ringUniforms.uAspect, aspect);
      context.uniform1f(ringUniforms.uTiltX, layout.tiltX + state.ringPitchOffset);
      context.uniform1f(ringUniforms.uTiltZ, layout.tiltZ + state.ringSelfAngle);
      context.uniform1f(ringUniforms.uRingPass, pass);
      context.uniform1f(ringUniforms.uRingOffset, state.ringOffset);
      context.activeTexture(context.TEXTURE0);
      context.bindTexture(context.TEXTURE_2D, ringTexture);
      context.uniform1i(ringUniforms.uRingTexture, 0);
      context.drawArrays(context.TRIANGLES, 0, ringGeometry.positions.length / 3);
    }

    function setPoseUniforms(uniforms, aspect, scale, kickProgress) {
      context.uniform1f(uniforms.uAspect, aspect);
      context.uniform1f(uniforms.uScale, scale);
      context.uniform1f(uniforms.uRotationX, state.modelRotationX);
      context.uniform1f(uniforms.uRotationY, state.modelRotationY);
      context.uniform1f(uniforms.uRotationZ, state.modelRotationZ);
      context.uniform1f(uniforms.uKick, kickProgress);
    }

    function drawSmiley() {
      const aspect = canvas.width / canvas.height;
      const minimumDimension = Math.min(canvas.width, canvas.height);
      const scale = (minimumDimension / canvas.height) * 0.875;
      const kickProgress = state.smileyKick >= 0 ? Math.min(1, state.smileyKick / 1.15) : 0;

      context.disable(context.BLEND);
      context.enable(context.DEPTH_TEST);
      context.depthFunc(context.LEQUAL);
      context.depthMask(true);
      context.clear(context.DEPTH_BUFFER_BIT);
      context.useProgram(modelProgram);
      bindAttribute(modelAttributes.position, modelPositionBuffer, 3);
      bindAttribute(modelAttributes.normal, modelNormalBuffer, 3);
      setPoseUniforms(modelUniforms, aspect, scale, kickProgress);
      context.drawArrays(context.TRIANGLES, 0, smileyModel.vertexCount);
      context.disable(context.DEPTH_TEST);
      context.enable(context.BLEND);
    }

    function isPointerOnRing(event) {
      const bounds = stage.getBoundingClientRect();
      const aspect = bounds.width / bounds.height;
      const layout = getRingLayout(aspect);
      const halfHeight = bounds.height / 2;
      const horizontalRadius = ringGeometry.radius * layout.ringScale * halfHeight;
      const verticalRadius = (
        ringGeometry.radius * Math.sin(layout.tiltX) +
        (ringBandHeight / 2) * Math.cos(layout.tiltX)
      ) * layout.ringScale * halfHeight;
      const offsetX = event.clientX - bounds.left - bounds.width / 2;
      const offsetY = event.clientY - bounds.top - bounds.height / 2;
      const radialDistance = Math.hypot(offsetX / horizontalRadius, offsetY / verticalRadius);
      return radialDistance > 0.38 && radialDistance < 1.18;
    }

    function updateRingReadout(force = false) {
      if (state.smileyKick >= 0 && !force) return;
      const speed = Math.abs(state.ringVelocity);
      const mode = state.dragging ? "model" : "automatic";
      if (!force && mode === state.motionMode) return;
      state.motionMode = mode;
      if (mode === "model") {
        phaseName.textContent = "MODEL 360°";
        phaseValue.textContent = "↻ FREE";
        const modelSpeed = Math.hypot(state.modelVelocityX, state.modelVelocityY);
        orbitMeter.style.width = `${Math.max(12, Math.min(100, Math.round((modelSpeed / 8) * 100)))}%`;
      } else {
        phaseName.textContent = "CREATIVE ORBIT";
        phaseValue.textContent = "← LIVE";
        orbitMeter.style.width = `${Math.max(8, Math.min(100, Math.round((speed / 0.55) * 100)))}%`;
      }
    }

    function triggerSmileyGreeting() {
      state.smileyKick = 0;
      state.modelVelocityX = 0;
      state.modelVelocityY = 0;
      state.modelVelocityZ = 0;
      state.modelTargetRotationX = state.modelRotationX;
      state.modelTargetRotationY = state.modelRotationY;
      state.modelTargetRotationZ = state.modelRotationZ;
      state.modelReturnDelay = 0;
      state.modelReturning = false;
      state.motionMode = "greeting";
      phaseName.textContent = "HELLO, AGAIN";
      phaseValue.textContent = ":)";
      orbitMeter.style.width = "100%";
      interactionHint.textContent = "笑脸收到了 · 松手后模型会自动回正";
      cursorLabel.textContent = "HELLO :)";
    }

    function resizeCanvas() {
      const pixelRatio = Math.min(Math.max(window.devicePixelRatio || 1, 1.75), 2);
      const width = Math.max(1, Math.round(stage.clientWidth * pixelRatio));
      const height = Math.max(1, Math.round(stage.clientHeight * pixelRatio));
      if (canvas.width !== width || canvas.height !== height) {
        canvas.width = width;
        canvas.height = height;
      }
      context.viewport(0, 0, width, height);
    }

    function render(time) {
      const now = time ?? performance.now();
      const delta = Math.min((now - state.lastFrame) / 1000, 0.05);
      state.lastFrame = now;

      state.ringVelocity *= Math.exp(-2.25 * delta);
      const automaticSpeed = reducedMotion ? 0 : 0.08;
      if (!reducedMotion && Math.abs(state.ringVelocity) < 0.12) {
        state.ringVelocity += (automaticSpeed - state.ringVelocity) * (1 - Math.exp(-1.1 * delta));
      }
      state.ringOffset = (state.ringOffset + state.ringVelocity * delta) % 1;

      state.modelVelocityX += (
        (state.modelTargetRotationX - state.modelRotationX) * 12 -
        state.modelVelocityX * 6.5
      ) * delta;
      state.modelVelocityY += (
        (state.modelTargetRotationY - state.modelRotationY) * 12 -
        state.modelVelocityY * 6.5
      ) * delta;
      state.modelVelocityZ += (
        (state.modelTargetRotationZ - state.modelRotationZ) * 18 -
        state.modelVelocityZ * 9
      ) * delta;
      state.modelRotationX += state.modelVelocityX * delta;
      state.modelRotationY += state.modelVelocityY * delta;
      state.modelRotationZ += state.modelVelocityZ * delta;

      const draggingModel = state.dragging;
      if (!draggingModel) {
        if (state.modelReturnDelay > 0) {
          state.modelReturnDelay = Math.max(0, state.modelReturnDelay - delta);
        } else if (!state.modelReturning) {
          const fullTurn = Math.PI * 2;
          state.modelTargetRotationX = Math.round(state.modelRotationX / fullTurn) * fullTurn;
          state.modelTargetRotationY = Math.round(state.modelRotationY / fullTurn) * fullTurn;
          state.modelTargetRotationZ = Math.round(state.modelRotationZ / fullTurn) * fullTurn;
          state.modelReturning = true;
        }
      }
      const ringSpringForce = (state.ringZTarget - state.ringZOffset) * 5;
      const ringDampingForce = -state.ringZVelocity * 5.4;
      state.ringZVelocity += (ringSpringForce + ringDampingForce) * delta;
      state.ringZOffset += state.ringZVelocity * delta;
      if (Math.abs(state.ringZOffset) > ringZInteractionLimit) {
        const boundary = Math.sign(state.ringZOffset) * ringZInteractionLimit;
        if ((boundary - state.ringZOffset) * state.ringZVelocity < 0) state.ringZVelocity = 0;
        state.ringZOffset = boundary;
      }
      const pitchSpringForce = (state.ringPitchTarget - state.ringPitchOffset) * 5;
      const pitchDampingForce = -state.ringPitchVelocity * 5.4;
      state.ringPitchVelocity += (pitchSpringForce + pitchDampingForce) * delta;
      state.ringPitchOffset += state.ringPitchVelocity * delta;
      const ringIdleAngle = reducedMotion ? -0.008 : -0.008 + Math.sin((now / 1000) * 0.42) * 0.006;
      state.ringSelfAngle = ringIdleAngle + state.ringZOffset;

      if (state.smileyKick >= 0) {
        state.smileyKick += delta;
        if (state.smileyKick > 1.15) {
          state.smileyKick = -1;
          state.motionMode = "";
          interactionHint.textContent = "鼠标在哪一侧，字环哪一侧缓缓抬高 · 横向拖中间模型绕中心轴自转 · 松手回正";
          cursorLabel.textContent = "DRAG TO ROTATE";
          updateRingReadout(true);
        }
      } else {
        updateRingReadout();
      }

      context.clearColor(0, 0, 0, 0);
      context.clear(context.COLOR_BUFFER_BIT);
      context.enable(context.BLEND);
      context.blendFunc(context.SRC_ALPHA, context.ONE_MINUS_SRC_ALPHA);
      context.disable(context.DEPTH_TEST);
      drawRing(0);
      drawSmiley();
      drawRing(1);

      window.requestAnimationFrame(render);
    }

    function setCursorPosition(event) {
      if (event.pointerType !== "mouse") return;
      const bounds = stage.getBoundingClientRect();
      cursorLabel.style.setProperty("--label-x", `${event.clientX - bounds.left - 18}px`);
      cursorLabel.style.setProperty("--label-y", `${event.clientY - bounds.top - 22}px`);
    }

    function updateRingTargetFromPointer(event) {
      const bounds = stage.getBoundingClientRect();
      const normalizedX = Math.max(
        -1,
        Math.min(1, (event.clientX - bounds.left - bounds.width / 2) / (bounds.width / 2))
      );
      const normalizedY = Math.max(
        -1,
        Math.min(1, (event.clientY - bounds.top - bounds.height / 2) / (bounds.height / 2))
      );
      state.ringZTarget = normalizedX * ringZInteractionLimit * 0.215;
      state.ringPitchTarget = -normalizedY * 0.035;
    }

    canvas.addEventListener("pointerdown", (event) => {
      if (event.button !== 0 && event.pointerType === "mouse") return;
      if (isPointerOnRing(event)) return;
      state.dragging = true;
      state.pointerId = event.pointerId;
      state.lastPointerX = event.clientX;
      state.lastPointerY = event.clientY;
      state.downTime = performance.now();
      state.dragDistance = 0;
      state.modelVelocityX = 0;
      state.modelVelocityY = 0;
      state.modelVelocityZ = 0;
      state.modelTargetRotationX = state.modelRotationX;
      state.modelTargetRotationY = state.modelRotationY;
      state.modelTargetRotationZ = state.modelRotationZ;
      state.modelReturnDelay = 0;
      state.modelReturning = false;
      state.motionMode = "";
      canvas.classList.add("is-dragging");
      canvas.classList.remove("is-over-ring");
      cursorLabel.classList.add("is-visible");
      cursorLabel.classList.add("is-active");
      cursorLabel.textContent = "ROTATE 360°";
      canvas.setPointerCapture(event.pointerId);
      updateRingReadout(true);
    });

    canvas.addEventListener("pointermove", (event) => {
      setCursorPosition(event);
      updateRingTargetFromPointer(event);
      if (!state.dragging) {
        const overRing = isPointerOnRing(event);
        canvas.classList.toggle("is-over-ring", overRing);
        if (event.pointerType === "mouse") {
          cursorLabel.classList.toggle("is-visible", !overRing);
          cursorLabel.textContent = "DRAG TO ROTATE";
        }
      }
      if (!state.dragging || event.pointerId !== state.pointerId) return;
      const movementX = event.clientX - state.lastPointerX;
      const movementY = event.clientY - state.lastPointerY;
      state.lastPointerX = event.clientX;
      state.lastPointerY = event.clientY;
      state.modelTargetRotationY -= movementX * 0.036;
      state.modelTargetRotationX = Math.max(
        -0.26,
        Math.min(0.26, state.modelTargetRotationX + movementY * 0.0012)
      );
      state.modelTargetRotationZ = Math.max(
        -0.1,
        Math.min(0.1, state.modelTargetRotationZ + movementX * 0.00025 + movementY * 0.0003)
      );
      state.dragDistance += Math.hypot(movementX, movementY);
      updateRingReadout();
    });

    function finishPointer(event) {
      if (event.pointerId !== state.pointerId) return;
      const elapsed = performance.now() - state.downTime;
      const wasClick = state.dragDistance < 6 && elapsed < 520;
      state.dragging = false;
      state.pointerId = null;
      canvas.classList.remove("is-dragging");
      cursorLabel.classList.remove("is-active");
      if (canvas.hasPointerCapture(event.pointerId)) {
        canvas.releasePointerCapture(event.pointerId);
      }

      if (event.pointerType !== "mouse") {
        state.ringZTarget = 0;
        state.ringPitchTarget = 0;
      }

      if (wasClick) {
        triggerSmileyGreeting();
      } else {
        state.motionMode = "";
        state.modelReturnDelay = 0.8;
        state.modelReturning = false;
        cursorLabel.textContent = "DRAG TO ROTATE";
        updateRingReadout(true);
      }
    }

    canvas.addEventListener("pointerup", finishPointer);
    canvas.addEventListener("pointercancel", finishPointer);
    canvas.addEventListener("pointerleave", () => {
      if (!state.dragging) {
        canvas.classList.remove("is-over-ring");
        cursorLabel.classList.remove("is-visible");
        state.ringZTarget = 0;
        state.ringPitchTarget = 0;
      }
    });

    canvas.addEventListener("keydown", (event) => {
      const key = event.key.toLowerCase();
      if (key === "arrowleft" || key === "arrowright" || key === "arrowup" || key === "arrowdown") {
        event.preventDefault();
        if (key === "arrowleft") state.modelTargetRotationY -= 0.18;
        if (key === "arrowright") state.modelTargetRotationY += 0.18;
        if (key === "arrowup") {
          state.modelTargetRotationX = Math.max(-0.26, state.modelTargetRotationX - 0.16);
        }
        if (key === "arrowdown") {
          state.modelTargetRotationX = Math.min(0.26, state.modelTargetRotationX + 0.16);
        }
        state.modelReturnDelay = 0.5;
        state.modelReturning = false;
        state.motionMode = "";
        updateRingReadout(true);
      } else if (key === " " || key === "enter") {
        event.preventDefault();
        triggerSmileyGreeting();
      }
    });

    window.addEventListener("resize", resizeCanvas);
    resizeCanvas();
    updateRingReadout(true);
    window.requestAnimationFrame(render);
  }

  createIceDust();
  initMechanicalCard();
  updateClock();
  window.setInterval(updateClock, 1000);

  try {
    mountOrbit();
  } catch (error) {
    console.error(error);
    canvas.hidden = true;
    fallback.hidden = false;
    interactionHint.textContent = "静态笑脸模式";
  }
})();
