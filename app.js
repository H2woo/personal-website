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

  function decodeMechanicalMesh(encoded) {
    const binary = window.atob(encoded);
    const bytes = new Uint8Array(binary.length);
    for (let index = 0; index < binary.length; index += 1) {
      bytes[index] = binary.charCodeAt(index);
    }
    const buffer = bytes.buffer;
    const header = new DataView(buffer);
    if (header.getUint32(0, true) !== 0x4d454853 || header.getUint32(4, true) !== 1) {
      throw new Error("Invalid mechanical mesh data");
    }
    const vertexCount = header.getUint32(8, true);
    const indexCount = header.getUint32(12, true);
    const positionOffset = 16;
    const normalOffset = positionOffset + vertexCount * 3 * 4;
    const indexOffset = normalOffset + vertexCount * 3 * 4;
    return {
      positions: new Float32Array(buffer, positionOffset, vertexCount * 3),
      normals: new Float32Array(buffer, normalOffset, vertexCount * 3),
      indices: new Uint16Array(buffer, indexOffset, indexCount),
      indexCount,
    };
  }

  function mechanicalMatrixIdentity() {
    return new Float32Array([1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1]);
  }

  function mechanicalMatrixMultiply(a, b) {
    const out = new Float32Array(16);
    for (let column = 0; column < 4; column += 1) {
      const offset = column * 4;
      out[offset] = a[0] * b[offset] + a[4] * b[offset + 1] + a[8] * b[offset + 2] + a[12] * b[offset + 3];
      out[offset + 1] = a[1] * b[offset] + a[5] * b[offset + 1] + a[9] * b[offset + 2] + a[13] * b[offset + 3];
      out[offset + 2] = a[2] * b[offset] + a[6] * b[offset + 1] + a[10] * b[offset + 2] + a[14] * b[offset + 3];
      out[offset + 3] = a[3] * b[offset] + a[7] * b[offset + 1] + a[11] * b[offset + 2] + a[15] * b[offset + 3];
    }
    return out;
  }

  function mechanicalRotationMatrix(x, y, z) {
    const cx = Math.cos(x);
    const sx = Math.sin(x);
    const cy = Math.cos(y);
    const sy = Math.sin(y);
    const cz = Math.cos(z);
    const sz = Math.sin(z);
    const rx = new Float32Array([1, 0, 0, 0, 0, cx, sx, 0, 0, -sx, cx, 0, 0, 0, 0, 1]);
    const ry = new Float32Array([cy, 0, -sy, 0, 0, 1, 0, 0, sy, 0, cy, 0, 0, 0, 0, 1]);
    const rz = new Float32Array([cz, sz, 0, 0, -sz, cz, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1]);
    return mechanicalMatrixMultiply(rz, mechanicalMatrixMultiply(ry, rx));
  }

  function mechanicalPerspective(fieldOfView, aspect, near, far) {
    const f = 1 / Math.tan(fieldOfView / 2);
    const rangeInverse = 1 / (near - far);
    return new Float32Array([
      f / aspect, 0, 0, 0,
      0, f, 0, 0,
      0, 0, (far + near) * rangeInverse, -1,
      0, 0, 2 * far * near * rangeInverse, 0,
    ]);
  }

  function createMechanicalShader(context, type, source) {
    const shader = context.createShader(type);
    context.shaderSource(shader, source);
    context.compileShader(shader);
    if (!context.getShaderParameter(shader, context.COMPILE_STATUS)) {
      throw new Error(context.getShaderInfoLog(shader) || "Mechanical shader compile failed");
    }
    return shader;
  }

  function initMechanicalViewer(card) {
    const stageEl = card.querySelector(".showcase-card__stage--mechanical");
    const modelCanvas = card.querySelector(".mechanical-canvas");
    if (!stageEl || !modelCanvas) return;

    let context = null;
    try {
      context = modelCanvas.getContext("webgl", {
        alpha: true,
        antialias: true,
        depth: true,
        premultipliedAlpha: true,
        powerPreference: "high-performance",
      });
      if (!context || !window.MECHANICAL_MESH_DATA) throw new Error("WebGL or mesh data unavailable");

      const vertexSource = `
        precision highp float;
        attribute vec3 aPosition;
        attribute vec3 aNormal;
        uniform mat4 uProjection;
        uniform mat4 uModelView;
        uniform mat3 uNormalMatrix;
        uniform float uMirror;
        varying vec3 vNormal;
        varying vec3 vViewPosition;
        void main() {
          vec4 modelViewPosition = uModelView * vec4(aPosition, 1.0);
          modelViewPosition.x *= uMirror;
          vec3 transformedNormal = uNormalMatrix * aNormal;
          transformedNormal.x *= uMirror;
          vNormal = normalize(transformedNormal);
          vViewPosition = -modelViewPosition.xyz;
          gl_Position = uProjection * modelViewPosition;
        }
      `;
      const fragmentSource = `
        precision highp float;
        uniform vec3 uBaseColor;
        varying vec3 vNormal;
        varying vec3 vViewPosition;
        void main() {
          vec3 normal = normalize(vNormal);
          vec3 viewDirection = normalize(vViewPosition);
          vec3 keyLight = normalize(vec3(0.48, 0.78, 0.68));
          vec3 fillLight = normalize(vec3(-0.72, 0.18, 0.56));
          vec3 backLight = normalize(vec3(0.12, -0.45, -0.72));
          float keyDiffuse = max(dot(normal, keyLight), 0.0);
          float fillDiffuse = max(dot(normal, fillLight), 0.0);
          float hemisphere = 0.5 + 0.5 * normal.y;
          vec3 ambient = mix(vec3(0.05, 0.13, 0.15), vec3(0.72, 0.9, 0.91), hemisphere) * 0.43;
          vec3 direct = vec3(1.0, 0.99, 0.96) * keyDiffuse * 0.86;
          direct += vec3(0.34, 0.83, 0.89) * fillDiffuse * 0.4;
          vec3 color = uBaseColor * (ambient + direct);
          vec3 keyHalf = normalize(keyLight + viewDirection);
          vec3 fillHalf = normalize(fillLight + viewDirection);
          float keySpecular = pow(max(dot(normal, keyHalf), 0.0), 46.0) * 0.78;
          float fillSpecular = pow(max(dot(normal, fillHalf), 0.0), 26.0) * 0.16;
          float fresnel = pow(1.0 - max(dot(normal, viewDirection), 0.0), 3.0);
          color += vec3(0.9, 1.0, 1.0) * keySpecular;
          color += vec3(0.45, 0.9, 0.94) * fillSpecular;
          color += vec3(0.4, 0.86, 0.9) * fresnel * 0.28;
          color += vec3(0.16, 0.55, 0.65) * max(dot(normal, backLight), 0.0) * 0.34;
          gl_FragColor = vec4(color, 1.0);
        }
      `;

      const program = context.createProgram();
      context.attachShader(program, createMechanicalShader(context, context.VERTEX_SHADER, vertexSource));
      context.attachShader(program, createMechanicalShader(context, context.FRAGMENT_SHADER, fragmentSource));
      context.linkProgram(program);
      if (!context.getProgramParameter(program, context.LINK_STATUS)) {
        throw new Error(context.getProgramInfoLog(program) || "Mechanical program link failed");
      }

      const mesh = decodeMechanicalMesh(window.MECHANICAL_MESH_DATA);
      const positionBuffer = context.createBuffer();
      context.bindBuffer(context.ARRAY_BUFFER, positionBuffer);
      context.bufferData(context.ARRAY_BUFFER, mesh.positions, context.STATIC_DRAW);
      const normalBuffer = context.createBuffer();
      context.bindBuffer(context.ARRAY_BUFFER, normalBuffer);
      context.bufferData(context.ARRAY_BUFFER, mesh.normals, context.STATIC_DRAW);
      const indexBuffer = context.createBuffer();
      context.bindBuffer(context.ELEMENT_ARRAY_BUFFER, indexBuffer);
      context.bufferData(context.ELEMENT_ARRAY_BUFFER, mesh.indices, context.STATIC_DRAW);

      const locations = {
        position: context.getAttribLocation(program, "aPosition"),
        normal: context.getAttribLocation(program, "aNormal"),
        projection: context.getUniformLocation(program, "uProjection"),
        modelView: context.getUniformLocation(program, "uModelView"),
        normalMatrix: context.getUniformLocation(program, "uNormalMatrix"),
        baseColor: context.getUniformLocation(program, "uBaseColor"),
        mirror: context.getUniformLocation(program, "uMirror"),
      };

      const state = {
        rotationX: 0,
        rotationY: 0,
        rotationZ: 0,
        targetX: 0,
        targetY: 0,
        targetZ: 0,
        velocityX: 0,
        velocityY: 0,
        velocityZ: 0,
        pointerActive: false,
        keyboardUntil: 0,
        lastFrame: performance.now(),
        visible: true,
      };
      if ("IntersectionObserver" in window) {
        new IntersectionObserver((entries) => {
          state.visible = entries[0].isIntersecting;
        }, { rootMargin: "120px" }).observe(card);
      }

      const viewMatrix = new Float32Array([1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, -3.0, 1]);
      let projectionMatrix = mechanicalMatrixIdentity();

      function resizeModelCanvas() {
        const pixelRatio = Math.min(Math.max(window.devicePixelRatio || 1, 2), 2.5);
        const width = Math.max(1, Math.round(modelCanvas.clientWidth * pixelRatio));
        const height = Math.max(1, Math.round(modelCanvas.clientHeight * pixelRatio));
        if (modelCanvas.width !== width || modelCanvas.height !== height) {
          modelCanvas.width = width;
          modelCanvas.height = height;
        }
        projectionMatrix = mechanicalPerspective(28 * Math.PI / 180, width / height, 0.1, 20);
        context.viewport(0, 0, width, height);
      }

      function drawMechanicalModel(now) {
        const delta = Math.min((now - state.lastFrame) / 1000, 0.05);
        state.lastFrame = now;
        if (!state.visible) return;

        const followingPointer = state.pointerActive || now < state.keyboardUntil;
        if (!followingPointer) {
          state.targetX = Math.sin(now / 3600) * 0.045;
          state.targetY = Math.sin(now / 2600) * 0.16;
          state.targetZ = Math.sin(now / 4300) * 0.02;
        }

        state.velocityX += ((state.targetX - state.rotationX) * 24 - state.velocityX * 8.6) * delta;
        state.velocityY += ((state.targetY - state.rotationY) * 24 - state.velocityY * 8.6) * delta;
        state.velocityZ += ((state.targetZ - state.rotationZ) * 26 - state.velocityZ * 9.4) * delta;
        state.rotationX += state.velocityX * delta;
        state.rotationY += state.velocityY * delta;
        state.rotationZ += state.velocityZ * delta;

        const modelMatrix = mechanicalRotationMatrix(state.rotationX, state.rotationY, state.rotationZ);
        const modelViewMatrix = mechanicalMatrixMultiply(viewMatrix, modelMatrix);
        const normalMatrix = new Float32Array([
          modelMatrix[0], modelMatrix[1], modelMatrix[2],
          modelMatrix[4], modelMatrix[5], modelMatrix[6],
          modelMatrix[8], modelMatrix[9], modelMatrix[10],
        ]);

        context.viewport(0, 0, modelCanvas.width, modelCanvas.height);
        context.clearColor(0, 0, 0, 0);
        context.clear(context.COLOR_BUFFER_BIT | context.DEPTH_BUFFER_BIT);
        context.enable(context.DEPTH_TEST);
        context.depthFunc(context.LEQUAL);
        context.enable(context.CULL_FACE);
        context.cullFace(context.BACK);
        /* The model is mirrored on X, which reverses triangle winding. */
        context.frontFace(context.CW);
        context.disable(context.BLEND);
        context.useProgram(program);
        context.uniformMatrix4fv(locations.projection, false, projectionMatrix);
        context.uniformMatrix4fv(locations.modelView, false, modelViewMatrix);
        context.uniformMatrix3fv(locations.normalMatrix, false, normalMatrix);
        context.uniform3f(locations.baseColor, 0.095, 0.49, 0.55);
        context.uniform1f(locations.mirror, -1);

        context.bindBuffer(context.ARRAY_BUFFER, positionBuffer);
        context.enableVertexAttribArray(locations.position);
        context.vertexAttribPointer(locations.position, 3, context.FLOAT, false, 0, 0);
        context.bindBuffer(context.ARRAY_BUFFER, normalBuffer);
        context.enableVertexAttribArray(locations.normal);
        context.vertexAttribPointer(locations.normal, 3, context.FLOAT, false, 0, 0);
        context.bindBuffer(context.ELEMENT_ARRAY_BUFFER, indexBuffer);
        context.drawElements(context.TRIANGLES, mesh.indexCount, context.UNSIGNED_SHORT, 0);
      }

      function aimModelAt(clientX, clientY) {
        const bounds = stageEl.getBoundingClientRect();
        if (!bounds.width || !bounds.height) return;
        const normalizedX = Math.max(-1, Math.min(1, ((clientX - bounds.left) / bounds.width) * 2 - 1));
        const normalizedY = Math.max(-1, Math.min(1, ((clientY - bounds.top) / bounds.height) * 2 - 1));
        state.pointerActive = true;
        state.targetY = normalizedX * 0.82;
        state.targetX = normalizedY * 0.36;
        state.targetZ = normalizedX * -0.05;
      }

      card.addEventListener("pointermove", (event) => {
        if (event.pointerType === "touch") return;
        aimModelAt(event.clientX, event.clientY);
      });

      card.addEventListener("pointerleave", () => {
        state.pointerActive = false;
      });

      card.addEventListener("pointercancel", () => {
        state.pointerActive = false;
      });

      card.addEventListener("keydown", (event) => {
        if (event.target !== card) return;
        const key = event.key.toLowerCase();
        if (!["arrowleft", "arrowright", "arrowup", "arrowdown"].includes(key)) return;
        event.preventDefault();
        state.pointerActive = false;
        state.keyboardUntil = performance.now() + 1800;
        if (key === "arrowleft") state.targetY = Math.max(-1.05, state.rotationY - 0.26);
        if (key === "arrowright") state.targetY = Math.min(1.05, state.rotationY + 0.26);
        if (key === "arrowup") state.targetX = Math.max(-0.5, state.rotationX - 0.16);
        if (key === "arrowdown") state.targetX = Math.min(0.5, state.rotationX + 0.16);
      });

      function renderMechanicalModel(now) {
        drawMechanicalModel(now);
        window.requestAnimationFrame(renderMechanicalModel);
      }

      resizeModelCanvas();
      if ("ResizeObserver" in window) new ResizeObserver(resizeModelCanvas).observe(modelCanvas);
      window.requestAnimationFrame(renderMechanicalModel);
      document.documentElement.dataset.mechanicalModelReady = "true";
    } catch (error) {
      console.warn("Mechanical 3D viewer switched to static fallback.", error);
      card.classList.add("is-static");
      if (context) {
        context.getExtension("WEBGL_lose_context")?.loseContext();
      }
    }
  }


  function decodeXiaozhiMesh(encoded) {
    const binary = window.atob(encoded);
    const bytes = new Uint8Array(binary.length);
    for (let index = 0; index < binary.length; index += 1) {
      bytes[index] = binary.charCodeAt(index);
    }
    const buffer = bytes.buffer;
    const header = new DataView(buffer);
    if (header.getUint32(0, true) !== 0x534d5a58 || header.getUint32(4, true) !== 1) {
      throw new Error("Invalid Xiaozhi mesh data");
    }
    const vertexCount = header.getUint32(8, true);
    const indexCount = header.getUint32(12, true);
    const materialCount = header.getUint32(16, true);
    const positionsOffset = header.getUint32(20, true);
    const normalsOffset = header.getUint32(24, true);
    const indicesOffset = header.getUint32(28, true);
    const size = [
      header.getFloat32(32, true),
      header.getFloat32(36, true),
      header.getFloat32(40, true),
    ];
    const materials = [];
    let cursor = 44;
    for (let index = 0; index < materialCount; index += 1) {
      materials.push({
        color: [
          header.getFloat32(cursor, true),
          header.getFloat32(cursor + 4, true),
          header.getFloat32(cursor + 8, true),
        ],
        start: 0,
        count: 0,
      });
      cursor += 12;
    }
    for (let index = 0; index < materialCount; index += 1) {
      materials[index].start = header.getUint32(cursor, true);
      materials[index].count = header.getUint32(cursor + 4, true);
      cursor += 8;
    }
    return {
      positions: new Uint16Array(buffer, positionsOffset, vertexCount * 3),
      normals: new Int8Array(buffer, normalsOffset, vertexCount * 3),
      indices: new Uint16Array(buffer, indicesOffset, indexCount),
      materials,
      size,
    };
  }

  function initModelViewer(card) {
    const stageEl = card.querySelector(".showcase-card__stage--model");
    const modelCanvas = card.querySelector(".model-canvas");
    if (!stageEl || !modelCanvas) return;

    let context = null;
    try {
      context = modelCanvas.getContext("webgl", {
        alpha: true,
        antialias: true,
        depth: true,
        premultipliedAlpha: true,
        powerPreference: "high-performance",
      });
      if (!context || !window.XIAOZHI_MESH_DATA) throw new Error("WebGL or Xiaozhi mesh data unavailable");

      const vertexSource = `
        precision highp float;
        attribute vec3 aPosition;
        attribute vec3 aNormal;
        uniform mat4 uProjection;
        uniform mat4 uModelView;
        uniform mat3 uNormalMatrix;
        uniform vec3 uSize;
        varying vec3 vNormal;
        varying vec3 vViewPosition;
        void main() {
          vec3 scaled = (aPosition - 0.5) * uSize;
          vec4 modelViewPosition = uModelView * vec4(scaled, 1.0);
          vNormal = normalize(uNormalMatrix * aNormal);
          vViewPosition = -modelViewPosition.xyz;
          gl_Position = uProjection * modelViewPosition;
        }
      `;
      const fragmentSource = `
        precision highp float;
        uniform vec3 uBaseColor;
        varying vec3 vNormal;
        varying vec3 vViewPosition;
        void main() {
          vec3 normal = normalize(vNormal);
          vec3 viewDirection = normalize(vViewPosition);
          vec3 keyLight = normalize(vec3(0.42, 0.74, 0.62));
          vec3 fillLight = normalize(vec3(-0.72, 0.18, 0.5));
          vec3 rimLight = normalize(vec3(0.08, -0.42, -0.72));
          float keyDiffuse = max(dot(normal, keyLight), 0.0);
          float fillDiffuse = max(dot(normal, fillLight), 0.0);
          float hemisphere = 0.5 + 0.5 * normal.y;
          vec3 ambient = mix(vec3(0.24, 0.22, 0.24), vec3(0.86, 0.85, 0.82), hemisphere) * 0.46;
          vec3 light = ambient + vec3(1.0, 0.985, 0.96) * keyDiffuse * 0.82 + vec3(0.66, 0.78, 0.9) * fillDiffuse * 0.22;
          vec3 color = uBaseColor * light;
          float keySpecular = pow(max(dot(normal, normalize(keyLight + viewDirection)), 0.0), 44.0) * 0.26;
          float fillSpecular = pow(max(dot(normal, normalize(fillLight + viewDirection)), 0.0), 22.0) * 0.06;
          float fresnel = pow(1.0 - max(dot(normal, viewDirection), 0.0), 3.0) * 0.1;
          color += vec3(1.0, 0.99, 0.96) * keySpecular;
          color += vec3(0.66, 0.82, 0.94) * fillSpecular;
          color += vec3(0.62, 0.84, 0.92) * fresnel;
          color += vec3(0.36, 0.62, 0.7) * max(dot(normal, rimLight), 0.0) * 0.16;
          gl_FragColor = vec4(pow(max(color, vec3(0.0)), vec3(1.0 / 2.2)), 1.0);
        }
      `;

      const program = context.createProgram();
      context.attachShader(program, createMechanicalShader(context, context.VERTEX_SHADER, vertexSource));
      context.attachShader(program, createMechanicalShader(context, context.FRAGMENT_SHADER, fragmentSource));
      context.linkProgram(program);
      if (!context.getProgramParameter(program, context.LINK_STATUS)) {
        throw new Error(context.getProgramInfoLog(program) || "Xiaozhi program link failed");
      }

      const mesh = decodeXiaozhiMesh(window.XIAOZHI_MESH_DATA);
      const positionBuffer = context.createBuffer();
      context.bindBuffer(context.ARRAY_BUFFER, positionBuffer);
      context.bufferData(context.ARRAY_BUFFER, mesh.positions, context.STATIC_DRAW);
      const normalBuffer = context.createBuffer();
      context.bindBuffer(context.ARRAY_BUFFER, normalBuffer);
      context.bufferData(context.ARRAY_BUFFER, mesh.normals, context.STATIC_DRAW);
      const indexBuffer = context.createBuffer();
      context.bindBuffer(context.ELEMENT_ARRAY_BUFFER, indexBuffer);
      context.bufferData(context.ELEMENT_ARRAY_BUFFER, mesh.indices, context.STATIC_DRAW);

      const locations = {
        position: context.getAttribLocation(program, "aPosition"),
        normal: context.getAttribLocation(program, "aNormal"),
        projection: context.getUniformLocation(program, "uProjection"),
        modelView: context.getUniformLocation(program, "uModelView"),
        normalMatrix: context.getUniformLocation(program, "uNormalMatrix"),
        baseColor: context.getUniformLocation(program, "uBaseColor"),
        size: context.getUniformLocation(program, "uSize"),
      };

      const BASE_YAW = Math.PI - 0.52;
      const BASE_PITCH = 0.24;
      const state = {
        rotationX: BASE_PITCH,
        rotationY: BASE_YAW,
        rotationZ: 0,
        targetX: BASE_PITCH,
        targetY: BASE_YAW,
        targetZ: 0,
        velocityX: 0,
        velocityY: 0,
        velocityZ: 0,
        pointerActive: false,
        keyboardUntil: 0,
        lastFrame: performance.now(),
        visible: true,
      };
      if ("IntersectionObserver" in window) {
        new IntersectionObserver((entries) => {
          state.visible = entries[0].isIntersecting;
        }, { rootMargin: "120px" }).observe(card);
      }

      const viewMatrix = new Float32Array([1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, -3.4, 1]);
      let projectionMatrix = mechanicalMatrixIdentity();

      function resizeModelCanvas() {
        const pixelRatio = Math.min(Math.max(window.devicePixelRatio || 1, 2), 2.5);
        const width = Math.max(1, Math.round(modelCanvas.clientWidth * pixelRatio));
        const height = Math.max(1, Math.round(modelCanvas.clientHeight * pixelRatio));
        if (modelCanvas.width !== width || modelCanvas.height !== height) {
          modelCanvas.width = width;
          modelCanvas.height = height;
        }
        projectionMatrix = mechanicalPerspective(28 * Math.PI / 180, width / height, 0.1, 20);
        context.viewport(0, 0, width, height);
      }

      function drawXiaozhiModel(now) {
        const delta = Math.min((now - state.lastFrame) / 1000, 0.05);
        state.lastFrame = now;
        if (!state.visible) return;

        const followingPointer = state.pointerActive || now < state.keyboardUntil;
        if (!followingPointer) {
          state.targetX = BASE_PITCH + Math.sin(now / 3900) * 0.035;
          state.targetY = BASE_YAW + Math.sin(now / 3100) * 0.14;
          state.targetZ = Math.sin(now / 4400) * 0.02;
        }

        state.velocityX += ((state.targetX - state.rotationX) * 24 - state.velocityX * 8.6) * delta;
        state.velocityY += ((state.targetY - state.rotationY) * 24 - state.velocityY * 8.6) * delta;
        state.velocityZ += ((state.targetZ - state.rotationZ) * 26 - state.velocityZ * 9.4) * delta;
        state.rotationX += state.velocityX * delta;
        state.rotationY += state.velocityY * delta;
        state.rotationZ += state.velocityZ * delta;

        const modelMatrix = mechanicalRotationMatrix(state.rotationX, state.rotationY, state.rotationZ);
        const modelViewMatrix = mechanicalMatrixMultiply(viewMatrix, modelMatrix);
        const normalMatrix = new Float32Array([
          modelMatrix[0], modelMatrix[1], modelMatrix[2],
          modelMatrix[4], modelMatrix[5], modelMatrix[6],
          modelMatrix[8], modelMatrix[9], modelMatrix[10],
        ]);

        context.viewport(0, 0, modelCanvas.width, modelCanvas.height);
        context.clearColor(0, 0, 0, 0);
        context.clear(context.COLOR_BUFFER_BIT | context.DEPTH_BUFFER_BIT);
        context.enable(context.DEPTH_TEST);
        context.depthFunc(context.LEQUAL);
        context.enable(context.CULL_FACE);
        context.cullFace(context.BACK);
        context.frontFace(context.CCW);
        context.disable(context.BLEND);
        context.useProgram(program);
        context.uniformMatrix4fv(locations.projection, false, projectionMatrix);
        context.uniformMatrix4fv(locations.modelView, false, modelViewMatrix);
        context.uniformMatrix3fv(locations.normalMatrix, false, normalMatrix);
        context.uniform3fv(locations.size, mesh.size);

        context.bindBuffer(context.ARRAY_BUFFER, positionBuffer);
        context.enableVertexAttribArray(locations.position);
        context.vertexAttribPointer(locations.position, 3, context.UNSIGNED_SHORT, true, 0, 0);
        context.bindBuffer(context.ARRAY_BUFFER, normalBuffer);
        context.enableVertexAttribArray(locations.normal);
        context.vertexAttribPointer(locations.normal, 3, context.BYTE, true, 0, 0);
        context.bindBuffer(context.ELEMENT_ARRAY_BUFFER, indexBuffer);

        mesh.materials.forEach((material) => {
          if (!material.count) return;
          context.uniform3fv(locations.baseColor, material.color);
          context.drawElements(context.TRIANGLES, material.count, context.UNSIGNED_SHORT, material.start * 2);
        });
      }

      function aimXiaozhiAt(clientX, clientY) {
        const bounds = stageEl.getBoundingClientRect();
        if (!bounds.width || !bounds.height) return;
        const normalizedX = Math.max(-1, Math.min(1, ((clientX - bounds.left) / bounds.width) * 2 - 1));
        const normalizedY = Math.max(-1, Math.min(1, ((clientY - bounds.top) / bounds.height) * 2 - 1));
        state.pointerActive = true;
        state.targetY = BASE_YAW + normalizedX * 0.85;
        state.targetX = BASE_PITCH + normalizedY * 0.34;
        state.targetZ = normalizedX * -0.045;
      }

      card.addEventListener("pointermove", (event) => {
        if (event.pointerType === "touch") return;
        aimXiaozhiAt(event.clientX, event.clientY);
      });

      card.addEventListener("pointerleave", () => {
        state.pointerActive = false;
      });

      card.addEventListener("pointercancel", () => {
        state.pointerActive = false;
      });

      card.addEventListener("keydown", (event) => {
        if (event.target !== card) return;
        const key = event.key.toLowerCase();
        if (!["arrowleft", "arrowright", "arrowup", "arrowdown"].includes(key)) return;
        event.preventDefault();
        state.pointerActive = false;
        state.keyboardUntil = performance.now() + 1800;
        if (key === "arrowleft") state.targetY -= 0.26;
        if (key === "arrowright") state.targetY += 0.26;
        if (key === "arrowup") state.targetX = Math.max(-0.4, state.targetX - 0.16);
        if (key === "arrowdown") state.targetX = Math.min(0.65, state.targetX + 0.16);
      });

      function renderXiaozhiModel(now) {
        drawXiaozhiModel(now);
        window.requestAnimationFrame(renderXiaozhiModel);
      }

      resizeModelCanvas();
      if ("ResizeObserver" in window) new ResizeObserver(resizeModelCanvas).observe(modelCanvas);
      window.requestAnimationFrame(renderXiaozhiModel);
      document.documentElement.dataset.xiaozhiModelReady = "true";
    } catch (error) {
      console.warn("Xiaozhi 3D viewer switched to static photos.", error);
      card.classList.add("is-model-static");
      if (context) {
        context.getExtension("WEBGL_lose_context")?.loseContext();
      }
    }
  }

  function initShowcaseCards() {
    const cards = Array.from(document.querySelectorAll(".showcase-card"));
    if (!cards.length) return;
    const coarsePointer = window.matchMedia("(hover: none), (pointer: coarse)").matches;

    cards.forEach((card) => {
      const isRailClone = Boolean(card.closest('[data-clone="true"]'));
      if (!isRailClone && card.classList.contains("showcase-card--mechanical")) {
        initMechanicalViewer(card);
      }
      if (!isRailClone && card.classList.contains("showcase-card--model")) {
        initModelViewer(card);
      }

      function keepExpandedCardInView() {
        card.style.setProperty("--shift", "0px");
        const bounds = card.getBoundingClientRect();
        if (!bounds.width) return;
        const expandedScale = window.matchMedia("(max-width: 820px)").matches ? 1.10 : 1.26;
        const centerX = bounds.left + bounds.width / 2;
        if (centerX < -bounds.width / 2 || centerX > window.innerWidth + bounds.width / 2) return;
        const margin = 16;
        const scaledHalfWidth = (card.offsetWidth * expandedScale) / 2;
        let shift = 0;
        if (centerX - scaledHalfWidth < margin) {
          shift = margin - (centerX - scaledHalfWidth);
        } else if (centerX + scaledHalfWidth > window.innerWidth - margin) {
          shift = window.innerWidth - margin - (centerX + scaledHalfWidth);
        }
        shift = Math.max(-bounds.width, Math.min(bounds.width, shift));
        if (Math.abs(shift) > 0.5) card.style.setProperty("--shift", `${shift.toFixed(1)}px`);
      }

      card.addEventListener("pointerenter", (event) => {
        if (event.pointerType === "touch") return;
        keepExpandedCardInView();
      });

      card.addEventListener("pointerleave", () => {
        card.style.setProperty("--shift", "0px");
      });

      card.addEventListener("focusin", () => {
        keepExpandedCardInView();
        window.requestAnimationFrame(keepExpandedCardInView);
      });

      card.addEventListener("focusout", (event) => {
        if (!card.contains(event.relatedTarget)) card.style.setProperty("--shift", "0px");
      });

      card.addEventListener("pointermove", (event) => {
        if (event.pointerType === "touch") return;
        const bounds = card.getBoundingClientRect();
        if (!bounds.width || !bounds.height) return;
        const normalizedX = Math.max(-1, Math.min(1, ((event.clientX - bounds.left) / bounds.width) * 2 - 1));
        const normalizedY = Math.max(-1, Math.min(1, ((event.clientY - bounds.top) / bounds.height) * 2 - 1));
        card.style.setProperty("--mx", normalizedX.toFixed(3));
        card.style.setProperty("--my", normalizedY.toFixed(3));
      });

      card.addEventListener("pointerleave", () => {
        card.style.setProperty("--mx", "0");
        card.style.setProperty("--my", "0");
      });

      card.addEventListener("pointerdown", (event) => {
        if (event.pointerType === "mouse" && !event.target.closest("a")) {
          event.preventDefault();
        }
      });

      card.addEventListener("click", (event) => {
        if (!coarsePointer || event.target.closest("a")) return;
        const willOpen = !card.classList.contains("is-open");
        cards.forEach((other) => other.classList.remove("is-open"));
        card.classList.toggle("is-open", willOpen);
        if (willOpen) {
          keepExpandedCardInView();
          window.requestAnimationFrame(keepExpandedCardInView);
        } else {
          card.style.setProperty("--shift", "0px");
        }
      });

      card.addEventListener("keydown", (event) => {
        if (event.target !== card) return;
        if (event.key === "Enter" || event.key === " ") {
          event.preventDefault();
          cards.forEach((other) => {
            if (other !== card) other.classList.remove("is-open");
          });
          card.classList.toggle("is-open");
        }
        if (event.key === "Escape") {
          card.classList.remove("is-open");
          card.blur();
        }
      });
    });

    document.addEventListener("pointerdown", (event) => {
      if (!coarsePointer) return;
      if (!event.target.closest(".showcase-card")) {
        cards.forEach((card) => card.classList.remove("is-open"));
      }
    });
  }

  function initPageTransitions() {
    const root = document.documentElement;
    const revealItems = Array.from(document.querySelectorAll("[data-reveal]"));

    if (reducedMotion || !("IntersectionObserver" in window)) {
      revealItems.forEach((item) => item.classList.add("is-visible"));
    } else if (revealItems.length) {
      root.classList.add("reveal-ready");
      const revealObserver = new IntersectionObserver((entries, observer) => {
        entries.forEach((entry) => {
          if (!entry.isIntersecting) return;
          entry.target.classList.add("is-visible");
          observer.unobserve(entry.target);
        });
      }, { rootMargin: "0px 0px -6% 0px", threshold: 0.06 });
      revealItems.forEach((item) => revealObserver.observe(item));
    }

    const hero = document.querySelector(".hero");
    let heroProgressFrame = 0;
    function updateHeroProgress() {
      heroProgressFrame = 0;
      if (!hero || reducedMotion) return;
      const distance = Math.max(hero.offsetHeight, 1);
      const progress = Math.min(1, Math.max(0, window.scrollY / distance));
      root.style.setProperty("--hero-p", progress.toFixed(4));
    }

    if (!reducedMotion) {
      const heroTop = document.querySelector(".hero__top");
      const heroBottom = document.querySelector(".hero__bottom");
      const heroRulers = document.querySelector(".hero__rulers");
      const heroLayers = [
        { el: heroTop, name: "hero-top-in", fallback: 1300 },
        { el: heroBottom, name: "hero-bottom-in", fallback: 1600 },
        { el: heroRulers, name: "hero-ruler-in", fallback: 1800 },
        { el: stage, name: "hero-stage-in", fallback: 1700 },
      ];
      heroLayers.forEach(({ el, name, fallback }) => {
        if (!el) return;
        const finish = () => el.classList.add("is-entered");
        el.addEventListener("animationend", (event) => {
          if (event.target === el && event.animationName === name) finish();
        });
        window.setTimeout(finish, fallback);
      });
    }

    function revealAtPageEnd() {
      if (window.innerHeight + window.scrollY < document.documentElement.scrollHeight - 4) return;
      revealItems.forEach((item) => item.classList.add("is-visible"));
    }
    revealAtPageEnd();
    updateHeroProgress();
    window.addEventListener("resize", updateHeroProgress, { passive: true });
    window.addEventListener("scroll", () => {
      root.classList.toggle("is-past-hero", window.scrollY > window.innerHeight * 0.38);
      revealAtPageEnd();
      if (!heroProgressFrame) heroProgressFrame = window.requestAnimationFrame(updateHeroProgress);
    }, { passive: true });
    root.classList.toggle("is-past-hero", window.scrollY > window.innerHeight * 0.38);

    const dots = Array.from(document.querySelectorAll("[data-page-dot]"));
    const dotsNav = document.querySelector("#page-dots");
    const sections = ["home", "work", "about", "contact"]
      .map((id) => document.getElementById(id))
      .filter(Boolean);
    let activeSection = "";

    function setActiveSection(id) {
      if (!id || id === activeSection) return;
      activeSection = id;
      dots.forEach((dot) => {
        const isCurrent = dot.dataset.pageDot === id;
        dot.classList.toggle("is-current", isCurrent);
        if (isCurrent) dot.setAttribute("aria-current", "location");
        else dot.removeAttribute("aria-current");
      });
      if (dotsNav) dotsNav.classList.remove("is-dark");
    }

    setActiveSection("home");
    if (sections.length && "IntersectionObserver" in window) {
      const sectionObserver = new IntersectionObserver((entries) => {
        entries.forEach((entry) => {
          if (entry.isIntersecting) setActiveSection(entry.target.id);
        });
      }, { rootMargin: "-45% 0px -45% 0px", threshold: 0 });
      sections.forEach((section) => sectionObserver.observe(section));
    }

    const veil = document.querySelector("#page-veil");
    if (!veil || reducedMotion) return;
    let veilTimer = 0;
    document.addEventListener("click", (event) => {
      const link = event.target.closest?.('a[href^="#"]');
      if (!link || link.classList.contains("skip-link")) return;
      const id = link.getAttribute("href").slice(1);
      if (!id || !document.getElementById(id)) return;
      veil.dataset.tone = id;
      veil.classList.remove("is-active");
      void veil.offsetWidth;
      veil.classList.add("is-active");
      window.clearTimeout(veilTimer);
      veilTimer = window.setTimeout(() => veil.classList.remove("is-active"), 1120);
    });
  }

  function initProjectRail() {
    const rail = document.querySelector("#project-rail");
    const track = document.querySelector("#project-rail-track");
    if (!rail || !track) return;
    const progress = document.querySelector("#rail-progress");
    const status = document.querySelector("#rail-status");
    const motionQuery = window.matchMedia("(prefers-reduced-motion: reduce)");
    const originalGroup = track.querySelector(".project-rail__group");

    function buildLoop() {
      if (!originalGroup || track.querySelector('.project-rail__group[data-clone]')) return;
      const clone = originalGroup.cloneNode(true);
      clone.dataset.clone = "true";
      clone.setAttribute("aria-hidden", "true");
      clone.querySelectorAll("[id]").forEach((element) => element.removeAttribute("id"));
      clone.querySelectorAll("[aria-labelledby]").forEach((element) => element.removeAttribute("aria-labelledby"));
      clone.querySelectorAll("[tabindex]").forEach((element) => element.setAttribute("tabindex", "-1"));
      clone.querySelectorAll(".showcase-card--mechanical").forEach((element) => element.classList.add("is-static"));
      clone.querySelectorAll(".showcase-card--model").forEach((element) => element.classList.add("is-model-static"));
      track.appendChild(clone);
    }
    buildLoop();

    const SPEED = 64;
    const MAX_BOOST = 2200;
    const MIN_BOOST = 12;
    const BOOST_DECAY = 2.2;
    let loopWidth = 0;
    let offset = 0;
    let hoverPaused = false;
    let focusPaused = false;
    let touchHoldUntil = 0;
    let lastFrame = performance.now();
    let staticMode = false;
    let lastStatusText = "";

    let dragging = false;
    let dragPointerId = null;
    let dragPointerType = "";
    let dragStartX = 0;
    let dragStartOffset = 0;
    let dragLastX = 0;
    let dragLastTime = 0;
    let dragVelocity = 0;
    let dragMoved = false;
    let momentum = 0;
    let suppressClickUntil = 0;
    let lastPointerDownAt = -Infinity;

    function normalizeOffset(value) {
      if (!(loopWidth > 0)) return value;
      return ((value % loopWidth) + loopWidth) % loopWidth;
    }

    function measure() {
      if (staticMode) {
        loopWidth = 0;
        offset = 0;
        return;
      }
      if (!originalGroup) {
        loopWidth = Math.max(0, track.scrollWidth - rail.clientWidth);
        return;
      }
      const gap = parseFloat(window.getComputedStyle(track).columnGap) || 0;
      loopWidth = Math.max(0, originalGroup.getBoundingClientRect().width + gap);
      if (loopWidth > 0) offset = normalizeOffset(offset);
    }

    function updateStatus(now) {
      if (!status) return;
      let text;
      if (staticMode) {
        text = "REDUCED MOTION · 可横向拖动浏览";
      } else if (dragging) {
        text = "DRAG · 拖动卡片中 ↔";
      } else if (momentum > MIN_BOOST) {
        text = `BOOST · ${Math.round((SPEED + momentum) / 10) * 10} px/s ←`;
      } else if (momentum < -MIN_BOOST) {
        text = `BRAKE · ${Math.max(0, Math.round((SPEED + momentum) / 10) * 10)} px/s`;
      } else if (hoverPaused) {
        text = "PAUSED · 悬停交互中";
      } else if (focusPaused) {
        text = "PAUSED · 浏览交互中";
      } else if (now < touchHoldUntil) {
        text = "PAUSED · 触摸操作中";
      } else {
        text = "AUTO · 持续向左滚动 ←";
      }
      if (text !== lastStatusText) {
        status.textContent = text;
        lastStatusText = text;
      }
    }

    function renderRail(now) {
      const delta = Math.min((now - lastFrame) / 1000, 0.05);
      lastFrame = now;
      if (!staticMode && loopWidth > 0) {
        if (dragging) {
          momentum = 0;
        } else {
          if (momentum !== 0) {
            momentum *= Math.exp(-delta * BOOST_DECAY);
            if (Math.abs(momentum) < MIN_BOOST) momentum = 0;
          }
          const paused = focusPaused || document.hidden || now < touchHoldUntil || hoverPaused;
          const boosting = Math.abs(momentum) >= MIN_BOOST;
          if (!paused || boosting) {
            const speed = (paused ? 0 : SPEED) + momentum;
            if (speed !== 0) offset = normalizeOffset(offset + speed * delta);
          }
        }
        if (offset < 0 || offset >= loopWidth) offset = normalizeOffset(offset);
        track.style.transform = `translate3d(${(-offset).toFixed(2)}px, 0, 0)`;
        if (progress) {
          progress.style.setProperty("--rail-p", (offset / loopWidth).toFixed(4));
        }
      }
      updateStatus(now);
      window.requestAnimationFrame(renderRail);
    }

    function applyMotionPreference() {
      staticMode = motionQuery.matches;
      rail.classList.toggle("is-static", staticMode);
      if (staticMode) {
        dragging = false;
        dragPointerId = null;
        momentum = 0;
        rail.classList.remove("is-dragging");
        track.style.transform = "none";
        if (progress) progress.style.removeProperty("--rail-p");
        rail.scrollLeft = 0;
        loopWidth = 0;
        offset = 0;
      } else {
        lastFrame = performance.now();
        measure();
      }
      updateStatus(performance.now());
    }

    rail.addEventListener("pointerdown", (event) => {
      lastPointerDownAt = performance.now();
      if (staticMode || !loopWidth) return;
      if (event.pointerType === "mouse" && event.button !== 0) return;
      const card = event.target.closest(".showcase-card");
      if (!card || event.target.closest("a")) return;
      dragging = true;
      dragPointerId = event.pointerId;
      dragPointerType = event.pointerType;
      dragStartX = event.clientX;
      dragStartOffset = offset;
      dragLastX = event.clientX;
      dragLastTime = performance.now();
      dragVelocity = 0;
      dragMoved = false;
      momentum = 0;
      if (event.pointerType === "touch") touchHoldUntil = performance.now() + 5000;
    });

    window.addEventListener("pointermove", (event) => {
      if (!dragging || event.pointerId !== dragPointerId) return;
      const now = performance.now();
      const dx = event.clientX - dragStartX;
      if (!dragMoved) {
        if (Math.abs(dx) < 6) {
          dragLastX = event.clientX;
          dragLastTime = now;
          return;
        }
        dragMoved = true;
        rail.classList.add("is-dragging");
      }
      const dt = Math.max(0.004, (now - dragLastTime) / 1000);
      const stepX = event.clientX - dragLastX;
      const instant = -stepX / dt;
      dragVelocity += (instant - dragVelocity) * Math.min(1, dt * 20);
      dragVelocity = Math.max(-MAX_BOOST * 1.5, Math.min(MAX_BOOST * 1.5, dragVelocity));
      dragLastX = event.clientX;
      dragLastTime = now;
      offset = normalizeOffset(dragStartOffset - dx);
      if (event.cancelable) event.preventDefault();
    }, { passive: false });

    function finishDrag(event) {
      if (!dragging || event.pointerId !== dragPointerId) return;
      const now = performance.now();
      const wasDrag = dragMoved;
      dragging = false;
      dragPointerId = null;
      dragMoved = false;
      rail.classList.remove("is-dragging");
      if (!wasDrag) return;
      const idle = Math.max(0, now - dragLastTime);
      let release = dragVelocity * Math.exp(-idle / 260);
      release = Math.max(-MAX_BOOST, Math.min(MAX_BOOST, release));
      momentum = Math.abs(release) > 80 ? release : 0;
      suppressClickUntil = now + 450;
      if (dragPointerType === "touch") touchHoldUntil = now + 1800;
      lastFrame = now;
      updateStatus(now);
    }

    window.addEventListener("pointerup", finishDrag);
    window.addEventListener("pointercancel", finishDrag);
    window.addEventListener("blur", () => {
      if (!dragging) return;
      dragging = false;
      dragPointerId = null;
      dragMoved = false;
      rail.classList.remove("is-dragging");
    });

    rail.addEventListener("click", (event) => {
      if (performance.now() > suppressClickUntil) return;
      event.preventDefault();
      event.stopPropagation();
    }, true);

    rail.addEventListener("dragstart", (event) => {
      event.preventDefault();
    });

    rail.addEventListener("pointerenter", (event) => {
      if (event.pointerType === "touch") return;
      hoverPaused = true;
    });

    rail.addEventListener("pointerleave", (event) => {
      if (event.pointerType === "touch") return;
      hoverPaused = false;
      lastFrame = performance.now();
    });

    rail.addEventListener("focusin", (event) => {
      if (dragging || performance.now() - lastPointerDownAt < 500) return;
      focusPaused = true;
      if (staticMode || !loopWidth) return;
      const focusedCard = event.target.closest?.(".showcase-card");
      if (!focusedCard) return;
      const trackLeft = track.getBoundingClientRect().left;
      const cardRect = focusedCard.getBoundingClientRect();
      const cardCenterInTrack = cardRect.left + cardRect.width / 2 - trackLeft;
      const target = cardCenterInTrack - rail.clientWidth / 2;
      offset = Math.max(0, Math.min(loopWidth - 1, target));
    });

    rail.addEventListener("focusout", (event) => {
      if (!rail.contains(event.relatedTarget)) {
        focusPaused = false;
        lastFrame = performance.now();
      }
    });

    window.addEventListener("resize", measure);
    window.addEventListener("load", measure);
    if ("ResizeObserver" in window) {
      const observer = new ResizeObserver(measure);
      observer.observe(rail);
      observer.observe(track);
      if (originalGroup) observer.observe(originalGroup);
    }
    if (motionQuery.addEventListener) {
      motionQuery.addEventListener("change", applyMotionPreference);
    }

    applyMotionPreference();
    measure();
    window.requestAnimationFrame(renderRail);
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
    const phrase = "LIU HAICHUAN® · 刘海川 · CREATIVE DESIGNER · ";
    let fontSize = 158;
    const maximumWidth = ringTextureSize.width - 220;
    const ringFont = (size) =>
      `500 ${size}px "Unbounded", "Arial Black", "Microsoft YaHei", "PingFang SC", "Noto Sans SC", sans-serif`;

    drawingContext.clearRect(0, 0, ringTextureSize.width, ringTextureSize.height);
    drawingContext.font = ringFont(fontSize);
    let phraseWidth = drawingContext.measureText(phrase).width;
    if (phraseWidth > maximumWidth) {
      fontSize *= maximumWidth / phraseWidth;
      drawingContext.font = ringFont(fontSize);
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
  initPageTransitions();
  initProjectRail();
  initShowcaseCards();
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

/* 02 / ABOUT — body log: lightbox + filters */
(() => {
  "use strict";
  if (!document.querySelector(".about-page")) return;
  const BASE = "assets/sports/records/";
      const SHOTS = [
        {
          sport: "SWIM 01", title: "泳池游泳", when: "2025.07.04 · 19:17", file: "swim-01-2025-07-04.webp",
          rows: [["距离", "1,150 m"], ["用时", "00:27:46"], ["平均配速", "2'25\" / 100 m"], ["平均心率", "132 次/分"], ["SWOLF", "100"], ["划水次数", "639 次"], ["总消耗", "336 kcal"]],
          note: "蛙泳 · 50 米泳池 · 23 趟 · 划水频率 23 次/分。最快配速与最佳 SWOLF 都在这条。"
        },
        {
          sport: "SWIM 02", title: "泳池游泳", when: "2025.07.12 · 18:12", file: "swim-02-2025-07-12.webp",
          rows: [["距离", "1,200 m"], ["用时", "00:31:41"], ["平均配速", "2'38\" / 100 m"], ["平均心率", "133 次/分"], ["SWOLF", "106"], ["划水次数", "669 次"], ["总消耗", "361 kcal"]],
          note: "蛙泳 · 50 米泳池 · 24 趟 · 划水频率 21 次/分。四条里最远的一次，也是配速最慢的一次。"
        },
        {
          sport: "SWIM 03", title: "泳池游泳", when: "2025.07.18 · 18:37", file: "swim-03-2025-07-18.webp",
          rows: [["距离", "1,100 m"], ["用时", "00:27:15"], ["平均配速", "2'29\" / 100 m"], ["平均心率", "135 次/分"], ["SWOLF", "101"], ["划水次数", "594 次"], ["总消耗", "320 kcal"]],
          note: "蛙泳 · 50 米泳池 · 22 趟 · 划水频率 21 次/分。比最快配速慢 4 秒。"
        },
        {
          sport: "SWIM 04", title: "泳池游泳", when: "2026.07.21 · 18:05", file: "swim-04-2026-07-21.webp",
          rows: [["距离", "1,050 m"], ["用时", "00:27:18"], ["平均配速", "2'36\" / 100 m"], ["平均心率", "133 次/分"], ["SWOLF", "101"], ["划水次数", "519 次"], ["总消耗", "279 kcal"]],
          note: "蛙泳 · 50 米泳池 · 21 趟 · 划水频率 19 次/分 · 活动热量 239 kcal。隔了一年，又回到泳池。"
        },
        {
          sport: "RIDE 01", title: "户外骑行", when: "2026.11.03 · 13:20", file: "ride-01-2026-11-03.webp",
          rows: [["距离", "5.55 km"], ["用时", "00:21:12"], ["平均速度", "15.71 km/h"], ["平均心率", "138 bpm"], ["训练负荷", "20（低）"], ["平均功率", "58 W"], ["平均踏频", "62 rpm"], ["累计爬升", "10.8 m"], ["总消耗", "179 kcal"]],
          note: "上坡 2% / 下坡 -2% · 下降 22.5 m。11 月的第一趟。"
        },
        {
          sport: "RIDE 02", title: "户外骑行", when: "2026.11.05 · 13:37", file: "ride-02-2026-11-05.webp",
          rows: [["距离", "5.67 km"], ["用时", "00:22:30"], ["平均速度", "15.12 km/h"], ["平均心率", "139 bpm"], ["训练负荷", "32（低）"], ["平均功率", "59 W"], ["平均踏频", "63 rpm"], ["累计爬升", "10.4 m"], ["总消耗", "196 kcal"]],
          note: "上坡 2% / 下坡 -2% · 下降 20.7 m。六条里均速最慢的一次，耗时也最长。"
        },
        {
          sport: "RIDE 03", title: "户外骑行", when: "2026.11.11 · 13:06", file: "ride-03-2026-11-11.webp",
          rows: [["距离", "5.90 km"], ["用时", "00:20:06"], ["平均速度", "17.61 km/h"], ["平均心率", "156 bpm"], ["训练负荷", "56（中）"], ["平均功率", "81 W"], ["平均踏频", "60 rpm"], ["累计爬升", "11.8 m"], ["总消耗", "212 kcal"]],
          note: "上坡 1% / 下坡 -2% · 下降 22.2 m。最快均速、最远距离都在这一趟。"
        },
        {
          sport: "RIDE 04", title: "户外骑行", when: "2026.11.23 · 08:14", file: "ride-04-2026-11-23.webp",
          rows: [["距离", "5.48 km"], ["用时", "00:19:26"], ["平均速度", "16.92 km/h"], ["平均心率", "145 bpm"], ["训练负荷", "33（低）"], ["平均功率", "80 W"], ["平均踏频", "61 rpm"], ["累计爬升", "6.3 m"], ["总消耗", "177 kcal"]],
          note: "上坡 0% / 下坡 0% · 下降 18.8 m。唯一一次早上八点多出门。"
        },
        {
          sport: "RIDE 05", title: "户外骑行", when: "2026.11.24 · 13:14", file: "ride-05-2026-11-24.webp",
          rows: [["距离", "5.42 km"], ["用时", "00:20:36"], ["平均速度", "15.79 km/h"], ["平均心率", "139 bpm"], ["训练负荷", "35（低）"], ["平均功率", "69 W"], ["平均踏频", "66 rpm"], ["累计爬升", "13.3 m"], ["总消耗", "191 kcal"]],
          note: "上坡 1% / 下坡 -2% · 下降 22.1 m。爬升 13.3 米，是六条里最高的一条。"
        },
        {
          sport: "RIDE 06", title: "户外骑行", when: "2026.11.27 · 17:49", file: "ride-06-2026-11-27.webp",
          rows: [["距离", "5.44 km"], ["用时", "00:18:36"], ["平均速度", "17.55 km/h"], ["平均心率", "158 bpm"], ["训练负荷", "69（中）"], ["平均功率", "88 W"], ["平均踏频", "63 rpm"], ["累计爬升", "12.0 m"], ["总消耗", "206 kcal"]],
          note: "上坡 2% / 下坡 -2% · 下降 7.0 m。最晚的一次，心率、功率和负荷都是六条里最高。"
        }
      ];
  
      /* ---------- Lightbox ---------- */
      const lightbox = document.getElementById("lightbox");
      const lbImg = document.getElementById("lbImg");
      const lbSport = document.getElementById("lbSport");
      const lbCount = document.getElementById("lbCount");
      const lbTitle = document.getElementById("lbTitle");
      const lbWhen = document.getElementById("lbWhen");
      const lbRows = document.getElementById("lbRows");
      const lbNote = document.getElementById("lbNote");
      let lbIndex = 0;
      let lastFocus = null;
  
      function renderLightbox(i) {
        lbIndex = (i + SHOTS.length) % SHOTS.length;
        const s = SHOTS[lbIndex];
        lbImg.src = BASE + s.file;
        lbImg.alt = `${s.title} ${s.when} 原始截图`;
        lbSport.textContent = s.sport;
        lbCount.textContent = `${String(lbIndex + 1).padStart(2, "0")} / ${SHOTS.length}`;
        lbTitle.textContent = s.title;
        lbWhen.textContent = s.when;
        lbRows.innerHTML = s.rows.map(([k, v]) => `<div><dt>${k}</dt><dd>${v}</dd></div>`).join("");
        lbNote.textContent = s.note;
      }
  
      function openLightbox(i) {
        hidePeek();
        lastFocus = document.activeElement;
        renderLightbox(i);
        lightbox.classList.add("is-open");
        lightbox.setAttribute("aria-hidden", "false");
        document.body.classList.add("is-locked");
        document.getElementById("lbClose").focus();
      }
  
      function closeLightbox() {
        lightbox.classList.remove("is-open");
        lightbox.setAttribute("aria-hidden", "true");
        document.body.classList.remove("is-locked");
        if (lastFocus && lastFocus.focus) lastFocus.focus();
      }
  
      document.getElementById("lbClose").addEventListener("click", closeLightbox);
      document.getElementById("lbPrev").addEventListener("click", () => renderLightbox(lbIndex - 1));
      document.getElementById("lbNext").addEventListener("click", () => renderLightbox(lbIndex + 1));
      lightbox.addEventListener("click", (e) => { if (e.target === lightbox) closeLightbox(); });
      document.addEventListener("keydown", (e) => {
        if (!lightbox.classList.contains("is-open")) return;
        if (e.key === "Escape") closeLightbox();
        if (e.key === "ArrowLeft") renderLightbox(lbIndex - 1);
        if (e.key === "ArrowRight") renderLightbox(lbIndex + 1);
        if (e.key === "Tab") {
          const focusables = lightbox.querySelectorAll("button");
          const first = focusables[0];
          const last = focusables[focusables.length - 1];
          if (e.shiftKey && document.activeElement === first) { e.preventDefault(); last.focus(); }
          else if (!e.shiftKey && document.activeElement === last) { e.preventDefault(); first.focus(); }
        }
      });
  
      document.querySelectorAll("[data-shot]").forEach((el) => {
        el.addEventListener("click", () => openLightbox(Number(el.dataset.shot)));
      });
  
      /* ---------- Filter (ALL / SWIM / RIDE) ---------- */
      const filterButtons = [...document.querySelectorAll(".filters button")];
      const rows = [...document.querySelectorAll(".row")];
      const shots = [...document.querySelectorAll(".shot")];

      /* ---------- Card deck (Ten frames) + arrow-hover peek ---------- */
      const deck = document.querySelector(".shots-deck");
      const peek = document.getElementById("deckPeek");
      const peekCard = document.getElementById("deckPeekCard");
      const peekImg = document.getElementById("deckPeekImg");
      const peekLabel = document.getElementById("deckPeekLabel");
      const reduceMotion = window.matchMedia("(prefers-reduced-motion: reduce)");
      let peekAnim = null;
      let peekSource = null;

      function layoutDeck() {
        if (!deck) return;
        const cards = shots.filter((s) => !s.hidden);
        const n = cards.length;
        if (!n) return;
        const deckW = deck.clientWidth;
        const cardW = cards[0].offsetWidth || 160;
        const cardH = cards[0].offsetHeight || cardW * 2.2;
        const compact = deckW < 640;
        const center = (n - 1) / 2;
        const maxRot = compact ? 13 : 17;
        const rotStep = n > 1 ? Math.min(compact ? 3.4 : 4, (maxRot * 2) / (n - 1)) : 0;
        const tiltInset = Math.abs(Math.sin((rotStep * center * Math.PI) / 180)) * cardH * 0.42;
        const maxStep = compact ? 46 : 88;
        const avail = deckW - cardW - tiltInset * 2 - 56;
        const step = n > 1 ? Math.max(compact ? 10 : 18, Math.min(maxStep, avail / (n - 1))) : 0;
        const arc = compact ? 1.25 : 2.4;
        cards.forEach((card, i) => {
          const k = i - center;
          card.style.setProperty("--x", `${(k * step).toFixed(2)}px`);
          card.style.setProperty("--y", `${(Math.abs(k) * Math.abs(k) * arc).toFixed(2)}px`);
          card.style.setProperty("--r", `${(k * rotStep).toFixed(2)}deg`);
          card.style.zIndex = String(10 + i);
        });
      }

      function sourceCard(index) {
        return shots.find((s) => Number(s.dataset.shot) === index && !s.hidden) || shots[index] || null;
      }

      function showPeek(index) {
        if (!peek || !SHOTS[index]) return;
        if (peekAnim) { try { peekAnim.cancel(); } catch (_) {} peekAnim = null; }
        const data = SHOTS[index];
        const srcEl = sourceCard(index);
        shots.forEach((s) => s.classList.toggle("is-source", s === srcEl));
        peekLabel.textContent = data.sport;
        peek.classList.toggle("is-ride", data.sport.startsWith("RIDE"));
        const full = BASE + data.file;
        if (peekImg.getAttribute("src") !== full) peekImg.src = full;
        peekImg.alt = `${data.title} ${data.when} 原始截图`;
        peek.classList.add("is-open");
        peek.setAttribute("aria-hidden", "false");
        peekSource = index;
        if (reduceMotion.matches || !srcEl) return;
        const cardRect = peekCard.getBoundingClientRect();
        const src = srcEl.getBoundingClientRect();
        const dx = src.left + src.width / 2 - (cardRect.left + cardRect.width / 2);
        const dy = src.top + src.height / 2 - (cardRect.top + cardRect.height / 2);
        const scale = src.width / cardRect.width;
        const rot = parseFloat(srcEl.style.getPropertyValue("--r")) || 0;
        peekAnim = peekCard.animate(
          [
            { transform: `translate(${dx}px, ${dy}px) rotate(${rot}deg) scale(${scale})`, opacity: 0.4 },
            { transform: "translate(0px, 0px) rotate(-2.2deg) scale(1)", opacity: 1 }
          ],
          { duration: 560, easing: "cubic-bezier(0.2, 0.85, 0.25, 1)" }
        );
      }

      function hidePeek() {
        if (!peek || !peek.classList.contains("is-open")) return;
        const srcEl = peekSource != null ? sourceCard(peekSource) : null;
        peekSource = null;
        shots.forEach((s) => s.classList.remove("is-source"));
        if (peekAnim) { try { peekAnim.cancel(); } catch (_) {} peekAnim = null; }
        peek.classList.remove("is-open");
        peek.setAttribute("aria-hidden", "true");
        if (reduceMotion.matches || !srcEl) return;
        const cardRect = peekCard.getBoundingClientRect();
        const src = srcEl.getBoundingClientRect();
        const dx = src.left + src.width / 2 - (cardRect.left + cardRect.width / 2);
        const dy = src.top + src.height / 2 - (cardRect.top + cardRect.height / 2);
        const scale = src.width / cardRect.width;
        peekAnim = peekCard.animate(
          [
            { transform: "translate(0px, 0px) rotate(-2.2deg) scale(1)", opacity: 1 },
            { transform: `translate(${dx}px, ${dy}px) rotate(0deg) scale(${scale})`, opacity: 0.25 }
          ],
          { duration: 340, easing: "cubic-bezier(0.4, 0, 0.6, 1)" }
        );
      }

      rows.forEach((row) => {
        const go = row.querySelector(".row__go");
        if (!go) return;
        const index = Number(row.dataset.shot);
        go.addEventListener("pointerenter", (e) => {
          if (e.pointerType !== "touch") showPeek(index);
        });
        go.addEventListener("pointerleave", (e) => {
          if (e.pointerType !== "touch") hidePeek();
        });
      });

      if (deck && window.ResizeObserver) {
        let raf = 0;
        new ResizeObserver(() => {
          cancelAnimationFrame(raf);
          raf = requestAnimationFrame(layoutDeck);
        }).observe(deck);
      } else {
        window.addEventListener("resize", layoutDeck);
      }
      layoutDeck();
      SHOTS.forEach((s) => { const im = new Image(); im.src = BASE + s.file; });

      filterButtons.forEach((btn) => {
        btn.addEventListener("click", () => {
          const kind = btn.dataset.filter;
          filterButtons.forEach((b) => b.setAttribute("aria-pressed", String(b === btn)));
          hidePeek();
          rows.forEach((r) => { r.hidden = !(kind === "all" || r.dataset.kind === kind); });
          shots.forEach((s) => {
            const k = s.classList.contains("shot--swim") ? "swim" : "ride";
            s.hidden = !(kind === "all" || k === kind);
          });
          layoutDeck();
        });
      });

      /* ---------- Certificate wall hover gallery ---------- */
      const wallFrame = document.querySelector(".wall__frame");
      const wallPeek = document.getElementById("wallPeek");
      if (wallFrame && wallPeek) {
        const showWallPeek = () => {
          wallPeek.classList.add("is-open");
          wallPeek.setAttribute("aria-hidden", "false");
        };
        const hideWallPeek = () => {
          wallPeek.classList.remove("is-open");
          wallPeek.setAttribute("aria-hidden", "true");
        };
        wallFrame.addEventListener("pointerenter", (e) => {
          if (e.pointerType !== "touch") showWallPeek();
        });
        wallFrame.addEventListener("pointerleave", (e) => {
          if (e.pointerType !== "touch") hideWallPeek();
        });
        window.addEventListener("scroll", hideWallPeek, { passive: true });
        document.addEventListener("keydown", (e) => {
          if (e.key === "Escape") hideWallPeek();
        });
      }
})();