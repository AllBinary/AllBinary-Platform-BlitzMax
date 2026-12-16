' Generated Code Do Not Modify
' package javax.microedition.khronos.opengles
' juses GL Buffer IntBuffer FloatBuffer

Interface GL10 Extends GL
    Method glActiveTexture(texture:Int)
    Method glAlphaFunc(func:Int, ref:Float)
    Method glBindTexture(target:Int, texture:Int)
    Method glBlendFunc(sfactor:Int, dfactor:Int)
    Method glClear(mask:Int)
    Method glClearColor(red:Float, green:Float, blue:Float, alpha:Float)
    Method glClearDepthf(depth:Float)
    Method glClearStencil(s:Int)
    Method glClientActiveTexture(texture:Int)
    Method glColor4f(red:Float, green:Float, blue:Float, alpha:Float)
    Method glColorMask(red:Int, green:Int, blue:Int, alpha:Int)
    Method glColorPointer(size:Int, type_:Int, stride:Int, pointer:Buffer)
    Method glCompressedTexImage2D(target:Int, level:Int, internalformat:Int, width:Int, height:Int, border:Int, imageSize:Int, data:Buffer)
    Method glCompressedTexSubImage2D(target:Int, level:Int, xoffset:Int, yoffset:Int, width:Int, height:Int, format:Int, imageSize:Int, data:Buffer)
    Method glCopyTexImage2D(target:Int, level:Int, internalformat:Int, x:Int, y:Int, width:Int, height:Int, border:Int)
    Method glCopyTexSubImage2D(target:Int, level:Int, xoffset:Int, yoffset:Int, x:Int, y:Int, width:Int, height:Int)
    Method glCullFace(mode:Int)
    Method glDeleteTextures(n:Int, textures:Int[], offset:Int)
    Method glDeleteTextures(n:Int, textures:IntBuffer)
    Method glDepthFunc(func:Int)
    Method glDepthMask(flag:Int)
    Method glDepthRangef(zNear:Float, zFar:Float)
    Method glDisable(cap:Int)
    Method glDisableClientState(array:Int)
    Method glDrawArrays(mode:Int, first:Int, count:Int)
    Method glDrawElements(mode:Int, count:Int, type_:Int, indices:Buffer)
    Method glEnable(cap:Int)
    Method glEnableClientState(array:Int)
    Method glFinish()
    Method glFlush()
    Method glFogf(pname:Int, param:Float)
    Method glFogfv(pname:Int, params:Float[], offset:Int)
    Method glFogfv(pname:Int, params:FloatBuffer)
    Method glFrontFace(mode:Int)
    Method glFrustumf(left:Float, right:Float, bottom:Float, top:Float, zNear:Float, zFar:Float)
    Method glGenTextures(n:Int, textures:Int[], offset:Int)
    Method glGenTextures(n:Int, textures:IntBuffer)
    Method glGetError:Int()
    Method glGetIntegerv(pname:Int, params:Int[], offset:Int)
    Method glGetIntegerv(pname:Int, params:IntBuffer)
    Method glGetString:String(name:Int)
    Method glHint(target:Int, mode:Int)
    Method glLightModelf(pname:Int, param:Float)
    Method glLightModelfv(pname:Int, params:Float[], offset:Int)
    Method glLightModelfv(pname:Int, params:FloatBuffer)
    Method glLightf(light:Int, pname:Int, param:Float)
    Method glLightfv(light:Int, pname:Int, params:Float[], offset:Int)
    Method glLightfv(light:Int, pname:Int, params:FloatBuffer)
    Method glLineWidth(width:Float)
    Method glLoadIdentity()
    Method glLoadMatrixf(m:Float[], offset:Int)
    Method glLoadMatrixf(m:FloatBuffer)
    Method glLogicOp(opcode:Int)
    Method glMaterialf(face:Int, pname:Int, param:Float)
    Method glMaterialfv(face:Int, pname:Int, params:Float[], offset:Int)
    Method glMaterialfv(face:Int, pname:Int, params:FloatBuffer)
    Method glMatrixMode(mode:Int)
    Method glMultMatrixf(m:Float[], offset:Int)
    Method glMultMatrixf(m:FloatBuffer)
    Method glMultiTexCoord4f(target:Int, s:Float, t:Float, r:Float, q:Float)
    Method glNormal3f(nx:Float, ny:Float, nz:Float)
    Method glNormalPointer(type_:Int, stride:Int, pointer:Buffer)
    Method glOrthof(left:Float, right:Float, bottom:Float, top:Float, zNear:Float, zFar:Float)
    Method glPixelStorei(pname:Int, param:Int)
    Method glPointSize(size:Float)
    Method glPolygonOffset(factor:Float, units:Float)
    Method glPopMatrix()
    Method glPushMatrix()
    Method glReadPixels(x:Int, y:Int, width:Int, height:Int, format:Int, type_:Int, pixels:Buffer)
    Method glRotatef(angle:Float, x:Float, y:Float, z:Float)
    Method glRotatex(angle:Int, x:Int, y:Int, z:Int)
    Method glSampleCoverage(value:Float, invert:Int)
    Method glScalef(x:Float, y:Float, z:Float)
    Method glScalex(x:Int, y:Int, z:Int)
    Method glScissor(x:Int, y:Int, width:Int, height:Int)
    Method glShadeModel(mode:Int)
    Method glStencilFunc(func:Int, ref:Int, mask:Int)
    Method glStencilMask(mask:Int)
    Method glStencilOp(fail:Int, zfail:Int, zpass:Int)
    Method glTexCoordPointer(size:Int, type_:Int, stride:Int, pointer:Buffer)
    Method glTexEnvf(target:Int, pname:Int, param:Float)
    Method glTexEnvfv(target:Int, pname:Int, params:Float[], offset:Int)
    Method glTexEnvfv(target:Int, pname:Int, params:FloatBuffer)
    Method glTexImage2D(target:Int, level:Int, internalformat:Int, width:Int, height:Int, border:Int, format:Int, type_:Int, pixels:Buffer)
    Method glTexParameterf(target:Int, pname:Int, param:Float)
    Method glTexParameteri(target:Int, pname:Int, param:Int)
    Method glTexSubImage2D(target:Int, level:Int, xoffset:Int, yoffset:Int, width:Int, height:Int, format:Int, type_:Int, pixels:Buffer)
    Method glTranslatef(x:Float, y:Float, z:Float)
    Method glVertexPointer(size:Int, type_:Int, stride:Int, pointer:Buffer)
    Method glViewport(x:Int, y:Int, width:Int, height:Int)
    Method glBegin(i:Int)
    Method glEnd()
    Method glVertex3f(f:Float, f2:Float, f3:Float)
    Method glPolygonMode(i:Int, i1:Int)
End Interface

Type GL10_S
    Global jinst:GL10_S
    Field GL_ADD:Int
    Field GL_ALIASED_LINE_WIDTH_RANGE:Int
    Field GL_ALIASED_POINT_SIZE_RANGE:Int
    Field GL_ALPHA:Int
    Field GL_ALPHA_BITS:Int
    Field GL_ALPHA_TEST:Int
    Field GL_ALWAYS:Int
    Field GL_AMBIENT:Int
    Field GL_AMBIENT_AND_DIFFUSE:Int
    Field GL_AND:Int
    Field GL_AND_INVERTED:Int
    Field GL_AND_REVERSE:Int
    Field GL_BACK:Int
    Field GL_BLEND:Int
    Field GL_BLUE_BITS:Int
    Field GL_BYTE:Int
    Field GL_CCW:Int
    Field GL_CLAMP_TO_EDGE:Int
    Field GL_CLEAR:Int
    Field GL_COLOR_ARRAY:Int
    Field GL_COLOR_BUFFER_BIT:Int
    Field GL_COLOR_LOGIC_OP:Int
    Field GL_COLOR_MATERIAL:Int
    Field GL_COMPRESSED_TEXTURE_FORMATS:Int
    Field GL_CONSTANT_ATTENUATION:Int
    Field GL_COPY:Int
    Field GL_COPY_INVERTED:Int
    Field GL_CULL_FACE:Int
    Field GL_CW:Int
    Field GL_DECAL:Int
    Field GL_DECR:Int
    Field GL_DEPTH_BITS:Int
    Field GL_DEPTH_BUFFER_BIT:Int
    Field GL_DEPTH_TEST:Int
    Field GL_DIFFUSE:Int
    Field GL_DITHER:Int
    Field GL_DONT_CARE:Int
    Field GL_DST_ALPHA:Int
    Field GL_DST_COLOR:Int
    Field GL_EMISSION:Int
    Field GL_EQUAL:Int
    Field GL_EQUIV:Int
    Field GL_EXP:Int
    Field GL_EXP2:Int
    Field GL_EXTENSIONS:Int
    Field GL_FALSE:Int
    Field GL_FASTEST:Int
    Field GL_FIXED:Int
    Field GL_FLAT:Int
    Field GL_FLOAT:Int
    Field GL_FOG:Int
    Field GL_FOG_COLOR:Int
    Field GL_FOG_DENSITY:Int
    Field GL_FOG_END:Int
    Field GL_FOG_HINT:Int
    Field GL_FOG_MODE:Int
    Field GL_FOG_START:Int
    Field GL_FRONT:Int
    Field GL_FRONT_AND_BACK:Int
    Field GL_GEQUAL:Int
    Field GL_GREATER:Int
    Field GL_GREEN_BITS:Int
    Field GL_IMPLEMENTATION_COLOR_READ_FORMAT_OES:Int
    Field GL_IMPLEMENTATION_COLOR_READ_TYPE_OES:Int
    Field GL_INCR:Int
    Field GL_INVALID_ENUM:Int
    Field GL_INVALID_OPERATION:Int
    Field GL_INVALID_VALUE:Int
    Field GL_INVERT:Int
    Field GL_KEEP:Int
    Field GL_LEQUAL:Int
    Field GL_LESS:Int
    Field GL_LIGHT_MODEL_AMBIENT:Int
    Field GL_LIGHT_MODEL_TWO_SIDE:Int
    Field GL_LIGHT0:Int
    Field GL_LIGHT1:Int
    Field GL_LIGHT2:Int
    Field GL_LIGHT3:Int
    Field GL_LIGHT4:Int
    Field GL_LIGHT5:Int
    Field GL_LIGHT6:Int
    Field GL_LIGHT7:Int
    Field GL_LIGHTING:Int
    Field GL_LINE_LOOP:Int
    Field GL_LINE_SMOOTH:Int
    Field GL_LINE_SMOOTH_HINT:Int
    Field GL_LINE_STRIP:Int
    Field GL_LINEAR:Int
    Field GL_LINEAR_ATTENUATION:Int
    Field GL_LINEAR_MIPMAP_LINEAR:Int
    Field GL_LINEAR_MIPMAP_NEAREST:Int
    Field GL_LINES:Int
    Field GL_LUMINANCE:Int
    Field GL_LUMINANCE_ALPHA:Int
    Field GL_MAX_ELEMENTS_INDICES:Int
    Field GL_MAX_ELEMENTS_VERTICES:Int
    Field GL_MAX_LIGHTS:Int
    Field GL_MAX_MODELVIEW_STACK_DEPTH:Int
    Field GL_MAX_PROJECTION_STACK_DEPTH:Int
    Field GL_MAX_TEXTURE_SIZE:Int
    Field GL_MAX_TEXTURE_STACK_DEPTH:Int
    Field GL_MAX_TEXTURE_UNITS:Int
    Field GL_MAX_VIEWPORT_DIMS:Int
    Field GL_MODELVIEW:Int
    Field GL_MODULATE:Int
    Field GL_MULTISAMPLE:Int
    Field GL_NAND:Int
    Field GL_NEAREST:Int
    Field GL_NEAREST_MIPMAP_LINEAR:Int
    Field GL_NEAREST_MIPMAP_NEAREST:Int
    Field GL_NEVER:Int
    Field GL_NICEST:Int
    Field GL_NO_ERROR:Int
    Field GL_NOOP:Int
    Field GL_NOR:Int
    Field GL_NORMAL_ARRAY:Int
    Field GL_NORMALIZE:Int
    Field GL_NOTEQUAL:Int
    Field GL_NUM_COMPRESSED_TEXTURE_FORMATS:Int
    Field GL_ONE:Int
    Field GL_ONE_MINUS_DST_ALPHA:Int
    Field GL_ONE_MINUS_DST_COLOR:Int
    Field GL_ONE_MINUS_SRC_ALPHA:Int
    Field GL_ONE_MINUS_SRC_COLOR:Int
    Field GL_OR:Int
    Field GL_OR_INVERTED:Int
    Field GL_OR_REVERSE:Int
    Field GL_OUT_OF_MEMORY:Int
    Field GL_PACK_ALIGNMENT:Int
    Field GL_PALETTE4_R5_G6_B5_OES:Int
    Field GL_PALETTE4_RGB5_A1_OES:Int
    Field GL_PALETTE4_RGB8_OES:Int
    Field GL_PALETTE4_RGBA4_OES:Int
    Field GL_PALETTE4_RGBA8_OES:Int
    Field GL_PALETTE8_R5_G6_B5_OES:Int
    Field GL_PALETTE8_RGB5_A1_OES:Int
    Field GL_PALETTE8_RGB8_OES:Int
    Field GL_PALETTE8_RGBA4_OES:Int
    Field GL_PALETTE8_RGBA8_OES:Int
    Field GL_PERSPECTIVE_CORRECTION_HINT:Int
    Field GL_POINT_SMOOTH:Int
    Field GL_POINT_SMOOTH_HINT:Int
    Field GL_POINTS:Int
    Field GL_POINT_FADE_THRESHOLD_SIZE:Int
    Field GL_POINT_SIZE:Int
    Field GL_POLYGON_OFFSET_FILL:Int
    Field GL_POLYGON_SMOOTH_HINT:Int
    Field GL_POSITION:Int
    Field GL_PROJECTION:Int
    Field GL_QUADRATIC_ATTENUATION:Int
    Field GL_RED_BITS:Int
    Field GL_RENDERER:Int
    Field GL_REPEAT:Int
    Field GL_REPLACE:Int
    Field GL_RESCALE_NORMAL:Int
    Field GL_RGB:Int
    Field GL_RGBA:Int
    Field GL_SAMPLE_ALPHA_TO_COVERAGE:Int
    Field GL_SAMPLE_ALPHA_TO_ONE:Int
    Field GL_SAMPLE_COVERAGE:Int
    Field GL_SCISSOR_TEST:Int
    Field GL_SET:Int
    Field GL_SHININESS:Int
    Field GL_SHORT:Int
    Field GL_SMOOTH:Int
    Field GL_SMOOTH_LINE_WIDTH_RANGE:Int
    Field GL_SMOOTH_POINT_SIZE_RANGE:Int
    Field GL_SPECULAR:Int
    Field GL_SPOT_CUTOFF:Int
    Field GL_SPOT_DIRECTION:Int
    Field GL_SPOT_EXPONENT:Int
    Field GL_SRC_ALPHA:Int
    Field GL_SRC_ALPHA_SATURATE:Int
    Field GL_SRC_COLOR:Int
    Field GL_STACK_OVERFLOW:Int
    Field GL_STACK_UNDERFLOW:Int
    Field GL_STENCIL_BITS:Int
    Field GL_STENCIL_BUFFER_BIT:Int
    Field GL_STENCIL_TEST:Int
    Field GL_SUBPIXEL_BITS:Int
    Field GL_TEXTURE:Int
    Field GL_TEXTURE_2D:Int
    Field GL_TEXTURE_COORD_ARRAY:Int
    Field GL_TEXTURE_ENV:Int
    Field GL_TEXTURE_ENV_COLOR:Int
    Field GL_TEXTURE_ENV_MODE:Int
    Field GL_TEXTURE_MAG_FILTER:Int
    Field GL_TEXTURE_MIN_FILTER:Int
    Field GL_TEXTURE_WRAP_S:Int
    Field GL_TEXTURE_WRAP_T:Int
    Field GL_TEXTURE0:Int
    Field GL_TEXTURE1:Int
    Field GL_TEXTURE2:Int
    Field GL_TEXTURE3:Int
    Field GL_TEXTURE4:Int
    Field GL_TEXTURE5:Int
    Field GL_TEXTURE6:Int
    Field GL_TEXTURE7:Int
    Field GL_TEXTURE8:Int
    Field GL_TEXTURE9:Int
    Field GL_TEXTURE10:Int
    Field GL_TEXTURE11:Int
    Field GL_TEXTURE12:Int
    Field GL_TEXTURE13:Int
    Field GL_TEXTURE14:Int
    Field GL_TEXTURE15:Int
    Field GL_TEXTURE16:Int
    Field GL_TEXTURE17:Int
    Field GL_TEXTURE18:Int
    Field GL_TEXTURE19:Int
    Field GL_TEXTURE20:Int
    Field GL_TEXTURE21:Int
    Field GL_TEXTURE22:Int
    Field GL_TEXTURE23:Int
    Field GL_TEXTURE24:Int
    Field GL_TEXTURE25:Int
    Field GL_TEXTURE26:Int
    Field GL_TEXTURE27:Int
    Field GL_TEXTURE28:Int
    Field GL_TEXTURE29:Int
    Field GL_TEXTURE30:Int
    Field GL_TEXTURE31:Int
    Field GL_TRIANGLE_FAN:Int
    Field GL_TRIANGLE_STRIP:Int
    Field GL_TRIANGLES:Int
    Field GL_TRUE:Int
    Field GL_UNPACK_ALIGNMENT:Int
    Field GL_UNSIGNED_BYTE:Int
    Field GL_UNSIGNED_SHORT:Int
    Field GL_UNSIGNED_SHORT_4_4_4_4:Int
    Field GL_UNSIGNED_SHORT_5_5_5_1:Int
    Field GL_UNSIGNED_SHORT_5_6_5:Int
    Field GL_VENDOR:Int
    Field GL_VERSION:Int
    Field GL_VERTEX_ARRAY:Int
    Field GL_XOR:Int
    Field GL_ZERO:Int

    Function jc:GL10_S()
        If jinst = Null Then
            jinst = New GL10_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.GL_ADD = 260
        Self.GL_ALIASED_LINE_WIDTH_RANGE = 33902
        Self.GL_ALIASED_POINT_SIZE_RANGE = 33901
        Self.GL_ALPHA = 6406
        Self.GL_ALPHA_BITS = 3413
        Self.GL_ALPHA_TEST = 3008
        Self.GL_ALWAYS = 519
        Self.GL_AMBIENT = 4608
        Self.GL_AMBIENT_AND_DIFFUSE = 5634
        Self.GL_AND = 5377
        Self.GL_AND_INVERTED = 5380
        Self.GL_AND_REVERSE = 5378
        Self.GL_BACK = 1029
        Self.GL_BLEND = 3042
        Self.GL_BLUE_BITS = 3412
        Self.GL_BYTE = 5120
        Self.GL_CCW = 2305
        Self.GL_CLAMP_TO_EDGE = 33071
        Self.GL_CLEAR = 5376
        Self.GL_COLOR_ARRAY = 32886
        Self.GL_COLOR_BUFFER_BIT = 16384
        Self.GL_COLOR_LOGIC_OP = 3058
        Self.GL_COLOR_MATERIAL = 2903
        Self.GL_COMPRESSED_TEXTURE_FORMATS = 34467
        Self.GL_CONSTANT_ATTENUATION = 4615
        Self.GL_COPY = 5379
        Self.GL_COPY_INVERTED = 5388
        Self.GL_CULL_FACE = 2884
        Self.GL_CW = 2304
        Self.GL_DECAL = 8449
        Self.GL_DECR = 7683
        Self.GL_DEPTH_BITS = 3414
        Self.GL_DEPTH_BUFFER_BIT = 256
        Self.GL_DEPTH_TEST = 2929
        Self.GL_DIFFUSE = 4609
        Self.GL_DITHER = 3024
        Self.GL_DONT_CARE = 4352
        Self.GL_DST_ALPHA = 772
        Self.GL_DST_COLOR = 774
        Self.GL_EMISSION = 5632
        Self.GL_EQUAL = 514
        Self.GL_EQUIV = 5385
        Self.GL_EXP = 2048
        Self.GL_EXP2 = 2049
        Self.GL_EXTENSIONS = 7939
        Self.GL_FALSE = 0
        Self.GL_FASTEST = 4353
        Self.GL_FIXED = 5132
        Self.GL_FLAT = 7424
        Self.GL_FLOAT = 5126
        Self.GL_FOG = 2912
        Self.GL_FOG_COLOR = 2918
        Self.GL_FOG_DENSITY = 2914
        Self.GL_FOG_END = 2916
        Self.GL_FOG_HINT = 3156
        Self.GL_FOG_MODE = 2917
        Self.GL_FOG_START = 2915
        Self.GL_FRONT = 1028
        Self.GL_FRONT_AND_BACK = 1032
        Self.GL_GEQUAL = 518
        Self.GL_GREATER = 516
        Self.GL_GREEN_BITS = 3411
        Self.GL_IMPLEMENTATION_COLOR_READ_FORMAT_OES = 35739
        Self.GL_IMPLEMENTATION_COLOR_READ_TYPE_OES = 35738
        Self.GL_INCR = 7682
        Self.GL_INVALID_ENUM = 1280
        Self.GL_INVALID_OPERATION = 1282
        Self.GL_INVALID_VALUE = 1281
        Self.GL_INVERT = 5386
        Self.GL_KEEP = 7680
        Self.GL_LEQUAL = 515
        Self.GL_LESS = 513
        Self.GL_LIGHT_MODEL_AMBIENT = 2899
        Self.GL_LIGHT_MODEL_TWO_SIDE = 2898
        Self.GL_LIGHT0 = 16384
        Self.GL_LIGHT1 = 16385
        Self.GL_LIGHT2 = 16386
        Self.GL_LIGHT3 = 16387
        Self.GL_LIGHT4 = 16388
        Self.GL_LIGHT5 = 16389
        Self.GL_LIGHT6 = 16390
        Self.GL_LIGHT7 = 16391
        Self.GL_LIGHTING = 2896
        Self.GL_LINE_LOOP = 2
        Self.GL_LINE_SMOOTH = 2848
        Self.GL_LINE_SMOOTH_HINT = 3154
        Self.GL_LINE_STRIP = 3
        Self.GL_LINEAR = 9729
        Self.GL_LINEAR_ATTENUATION = 4616
        Self.GL_LINEAR_MIPMAP_LINEAR = 9987
        Self.GL_LINEAR_MIPMAP_NEAREST = 9985
        Self.GL_LINES = 1
        Self.GL_LUMINANCE = 6409
        Self.GL_LUMINANCE_ALPHA = 6410
        Self.GL_MAX_ELEMENTS_INDICES = 33001
        Self.GL_MAX_ELEMENTS_VERTICES = 33000
        Self.GL_MAX_LIGHTS = 3377
        Self.GL_MAX_MODELVIEW_STACK_DEPTH = 3382
        Self.GL_MAX_PROJECTION_STACK_DEPTH = 3384
        Self.GL_MAX_TEXTURE_SIZE = 3379
        Self.GL_MAX_TEXTURE_STACK_DEPTH = 3385
        Self.GL_MAX_TEXTURE_UNITS = 34018
        Self.GL_MAX_VIEWPORT_DIMS = 3386
        Self.GL_MODELVIEW = 5888
        Self.GL_MODULATE = 8448
        Self.GL_MULTISAMPLE = 32925
        Self.GL_NAND = 5390
        Self.GL_NEAREST = 9728
        Self.GL_NEAREST_MIPMAP_LINEAR = 9986
        Self.GL_NEAREST_MIPMAP_NEAREST = 9984
        Self.GL_NEVER = 512
        Self.GL_NICEST = 4354
        Self.GL_NO_ERROR = 0
        Self.GL_NOOP = 5381
        Self.GL_NOR = 5384
        Self.GL_NORMAL_ARRAY = 32885
        Self.GL_NORMALIZE = 2977
        Self.GL_NOTEQUAL = 517
        Self.GL_NUM_COMPRESSED_TEXTURE_FORMATS = 34466
        Self.GL_ONE = 1
        Self.GL_ONE_MINUS_DST_ALPHA = 773
        Self.GL_ONE_MINUS_DST_COLOR = 775
        Self.GL_ONE_MINUS_SRC_ALPHA = 771
        Self.GL_ONE_MINUS_SRC_COLOR = 769
        Self.GL_OR = 5383
        Self.GL_OR_INVERTED = 5389
        Self.GL_OR_REVERSE = 5387
        Self.GL_OUT_OF_MEMORY = 1285
        Self.GL_PACK_ALIGNMENT = 3333
        Self.GL_PALETTE4_R5_G6_B5_OES = 35730
        Self.GL_PALETTE4_RGB5_A1_OES = 35732
        Self.GL_PALETTE4_RGB8_OES = 35728
        Self.GL_PALETTE4_RGBA4_OES = 35731
        Self.GL_PALETTE4_RGBA8_OES = 35729
        Self.GL_PALETTE8_R5_G6_B5_OES = 35735
        Self.GL_PALETTE8_RGB5_A1_OES = 35737
        Self.GL_PALETTE8_RGB8_OES = 35733
        Self.GL_PALETTE8_RGBA4_OES = 35736
        Self.GL_PALETTE8_RGBA8_OES = 35734
        Self.GL_PERSPECTIVE_CORRECTION_HINT = 3152
        Self.GL_POINT_SMOOTH = 2832
        Self.GL_POINT_SMOOTH_HINT = 3153
        Self.GL_POINTS = 0
        Self.GL_POINT_FADE_THRESHOLD_SIZE = 33064
        Self.GL_POINT_SIZE = 2833
        Self.GL_POLYGON_OFFSET_FILL = 32823
        Self.GL_POLYGON_SMOOTH_HINT = 3155
        Self.GL_POSITION = 4611
        Self.GL_PROJECTION = 5889
        Self.GL_QUADRATIC_ATTENUATION = 4617
        Self.GL_RED_BITS = 3410
        Self.GL_RENDERER = 7937
        Self.GL_REPEAT = 10497
        Self.GL_REPLACE = 7681
        Self.GL_RESCALE_NORMAL = 32826
        Self.GL_RGB = 6407
        Self.GL_RGBA = 6408
        Self.GL_SAMPLE_ALPHA_TO_COVERAGE = 32926
        Self.GL_SAMPLE_ALPHA_TO_ONE = 32927
        Self.GL_SAMPLE_COVERAGE = 32928
        Self.GL_SCISSOR_TEST = 3089
        Self.GL_SET = 5391
        Self.GL_SHININESS = 5633
        Self.GL_SHORT = 5122
        Self.GL_SMOOTH = 7425
        Self.GL_SMOOTH_LINE_WIDTH_RANGE = 2850
        Self.GL_SMOOTH_POINT_SIZE_RANGE = 2834
        Self.GL_SPECULAR = 4610
        Self.GL_SPOT_CUTOFF = 4614
        Self.GL_SPOT_DIRECTION = 4612
        Self.GL_SPOT_EXPONENT = 4613
        Self.GL_SRC_ALPHA = 770
        Self.GL_SRC_ALPHA_SATURATE = 776
        Self.GL_SRC_COLOR = 768
        Self.GL_STACK_OVERFLOW = 1283
        Self.GL_STACK_UNDERFLOW = 1284
        Self.GL_STENCIL_BITS = 3415
        Self.GL_STENCIL_BUFFER_BIT = 1024
        Self.GL_STENCIL_TEST = 2960
        Self.GL_SUBPIXEL_BITS = 3408
        Self.GL_TEXTURE = 5890
        Self.GL_TEXTURE_2D = 3553
        Self.GL_TEXTURE_COORD_ARRAY = 32888
        Self.GL_TEXTURE_ENV = 8960
        Self.GL_TEXTURE_ENV_COLOR = 8705
        Self.GL_TEXTURE_ENV_MODE = 8704
        Self.GL_TEXTURE_MAG_FILTER = 10240
        Self.GL_TEXTURE_MIN_FILTER = 10241
        Self.GL_TEXTURE_WRAP_S = 10242
        Self.GL_TEXTURE_WRAP_T = 10243
        Self.GL_TEXTURE0 = 33984
        Self.GL_TEXTURE1 = 33985
        Self.GL_TEXTURE2 = 33986
        Self.GL_TEXTURE3 = 33987
        Self.GL_TEXTURE4 = 33988
        Self.GL_TEXTURE5 = 33989
        Self.GL_TEXTURE6 = 33990
        Self.GL_TEXTURE7 = 33991
        Self.GL_TEXTURE8 = 33992
        Self.GL_TEXTURE9 = 33993
        Self.GL_TEXTURE10 = 33994
        Self.GL_TEXTURE11 = 33995
        Self.GL_TEXTURE12 = 33996
        Self.GL_TEXTURE13 = 33997
        Self.GL_TEXTURE14 = 33998
        Self.GL_TEXTURE15 = 33999
        Self.GL_TEXTURE16 = 34000
        Self.GL_TEXTURE17 = 34001
        Self.GL_TEXTURE18 = 34002
        Self.GL_TEXTURE19 = 34003
        Self.GL_TEXTURE20 = 34004
        Self.GL_TEXTURE21 = 34005
        Self.GL_TEXTURE22 = 34006
        Self.GL_TEXTURE23 = 34007
        Self.GL_TEXTURE24 = 34008
        Self.GL_TEXTURE25 = 34009
        Self.GL_TEXTURE26 = 34010
        Self.GL_TEXTURE27 = 34011
        Self.GL_TEXTURE28 = 34012
        Self.GL_TEXTURE29 = 34013
        Self.GL_TEXTURE30 = 34014
        Self.GL_TEXTURE31 = 34015
        Self.GL_TRIANGLE_FAN = 6
        Self.GL_TRIANGLE_STRIP = 5
        Self.GL_TRIANGLES = 4
        Self.GL_TRUE = 1
        Self.GL_UNPACK_ALIGNMENT = 3317
        Self.GL_UNSIGNED_BYTE = 5121
        Self.GL_UNSIGNED_SHORT = 5123
        Self.GL_UNSIGNED_SHORT_4_4_4_4 = 32819
        Self.GL_UNSIGNED_SHORT_5_5_5_1 = 32820
        Self.GL_UNSIGNED_SHORT_5_6_5 = 33635
        Self.GL_VENDOR = 7936
        Self.GL_VERSION = 7938
        Self.GL_VERTEX_ARRAY = 32884
        Self.GL_XOR = 5382
        Self.GL_ZERO = 0
    End Method
End Type

