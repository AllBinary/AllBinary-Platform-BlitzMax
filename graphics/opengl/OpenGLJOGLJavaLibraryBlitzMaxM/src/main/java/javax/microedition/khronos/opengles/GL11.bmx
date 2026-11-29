' Generated Code Do Not Modify
' package javax.microedition.khronos.opengles
' juses Buffer FloatBuffer IntBuffer

Interface GL11 Extends GL10
    Method glBindBuffer(target:Int, buffer_l:Int)
    Method glBufferData(target:Int, size:Int, data:Buffer, usage:Int)
    Method glBufferSubData(target:Int, offset:Int, size:Int, data:Buffer)
    Method glClipPlanef(plane:Int, equation:Float[], offset:Int)
    Method glClipPlanef(plane:Int, equation:FloatBuffer)
    Method glColor4ub(red:Int, green:Int, blue:Int, alpha:Int)
    Method glColorPointer(size:Int, type_:Int, stride:Int, offset:Int)
    Method glDeleteBuffers(n:Int, buffers:Int[], offset:Int)
    Method glDeleteBuffers(n:Int, buffers:IntBuffer)
    Method glDrawElements(mode:Int, count:Int, type_:Int, offset:Int)
    Method glGenBuffers(n:Int, buffers:Int[], offset:Int)
    Method glGenBuffers(n:Int, buffers:IntBuffer)
    Method glGetBufferParameteriv(target:Int, pname:Int, params:Int[], offset:Int)
    Method glGetBufferParameteriv(target:Int, pname:Int, params:IntBuffer)
    Method glGetClipPlanef(pname:Int, eqn:Float[], offset:Int)
    Method glGetClipPlanef(pname:Int, eqn:FloatBuffer)
    Method glGetFloatv(pname:Int, params:Float[], offset:Int)
    Method glGetFloatv(pname:Int, params:FloatBuffer)
    Method glGetLightfv(light:Int, pname:Int, params:Float[], offset:Int)
    Method glGetLightfv(light:Int, pname:Int, params:FloatBuffer)
    Method glGetMaterialfv(face:Int, pname:Int, params:Float[], offset:Int)
    Method glGetMaterialfv(face:Int, pname:Int, params:FloatBuffer)
    Method glGetTexEnviv(env:Int, pname:Int, params:Int[], offset:Int)
    Method glGetTexEnviv(env:Int, pname:Int, params:IntBuffer)
    Method glGetTexParameterfv(target:Int, pname:Int, params:Float[], offset:Int)
    Method glGetTexParameterfv(target:Int, pname:Int, params:FloatBuffer)
    Method glGetTexParameteriv(target:Int, pname:Int, params:Int[], offset:Int)
    Method glGetTexParameteriv(target:Int, pname:Int, params:IntBuffer)
    Method glIsBuffer:Int(buffer_l:Int)
    Method glIsEnabled:Int(cap:Int)
    Method glIsTexture:Int(texture:Int)
    Method glNormalPointer(type_:Int, stride:Int, offset:Int)
    Method glPointParameterf(pname:Int, param:Float)
    Method glPointParameterfv(pname:Int, params:Float[], offset:Int)
    Method glPointParameterfv(pname:Int, params:FloatBuffer)
    Method glTexCoordPointer(size:Int, type_:Int, stride:Int, offset:Int)
    Method glTexEnvi(target:Int, pname:Int, param:Int)
    Method glTexEnviv(target:Int, pname:Int, params:Int[], offset:Int)
    Method glTexEnviv(target:Int, pname:Int, params:IntBuffer)
    Method glTexParameterfv(target:Int, pname:Int, params:Float[], offset:Int)
    Method glTexParameterfv(target:Int, pname:Int, params:FloatBuffer)
    Method glTexParameteri(target:Int, pname:Int, param:Int)
    Method glTexParameteriv(target:Int, pname:Int, params:Int[], offset:Int)
    Method glTexParameteriv(target:Int, pname:Int, params:IntBuffer)
    Method glVertexPointer(size:Int, type_:Int, stride:Int, offset:Int)
End Interface

Type GL11_S
    Global jinst:GL11_S
    Field GL_ACTIVE_TEXTURE:Int
    Field GL_ADD_SIGNED:Int
    Field GL_ALPHA_SCALE:Int
    Field GL_ALPHA_TEST_FUNC:Int
    Field GL_ALPHA_TEST_REF:Int
    Field GL_ARRAY_BUFFER:Int
    Field GL_ARRAY_BUFFER_BINDING:Int
    Field GL_BLEND_DST:Int
    Field GL_BLEND_SRC:Int
    Field GL_BUFFER_ACCESS:Int
    Field GL_BUFFER_SIZE:Int
    Field GL_BUFFER_USAGE:Int
    Field GL_CLIENT_ACTIVE_TEXTURE:Int
    Field GL_CLIP_PLANE0:Int
    Field GL_CLIP_PLANE1:Int
    Field GL_CLIP_PLANE2:Int
    Field GL_CLIP_PLANE3:Int
    Field GL_CLIP_PLANE4:Int
    Field GL_CLIP_PLANE5:Int
    Field GL_COLOR_ARRAY_BUFFER_BINDING:Int
    Field GL_COLOR_ARRAY_POINTER:Int
    Field GL_COLOR_ARRAY_SIZE:Int
    Field GL_COLOR_ARRAY_STRIDE:Int
    Field GL_COLOR_ARRAY_TYPE:Int
    Field GL_COLOR_CLEAR_VALUE:Int
    Field GL_COLOR_WRITEMASK:Int
    Field GL_COMBINE:Int
    Field GL_COMBINE_ALPHA:Int
    Field GL_COMBINE_RGB:Int
    Field GL_CONSTANT:Int
    Field GL_COORD_REPLACE_OES:Int
    Field GL_CULL_FACE_MODE:Int
    Field GL_CURRENT_COLOR:Int
    Field GL_CURRENT_NORMAL:Int
    Field GL_CURRENT_TEXTURE_COORDS:Int
    Field GL_DEPTH_CLEAR_VALUE:Int
    Field GL_DEPTH_FUNC:Int
    Field GL_DEPTH_RANGE:Int
    Field GL_DEPTH_WRITEMASK:Int
    Field GL_DOT3_RGB:Int
    Field GL_DOT3_RGBA:Int
    Field GL_DYNAMIC_DRAW:Int
    Field GL_ELEMENT_ARRAY_BUFFER:Int
    Field GL_ELEMENT_ARRAY_BUFFER_BINDING:Int
    Field GL_FRONT_FACE:Int
    Field GL_GENERATE_MIPMAP:Int
    Field GL_GENERATE_MIPMAP_HINT:Int
    Field GL_INTERPOLATE:Int
    Field GL_LINE_WIDTH:Int
    Field GL_LOGIC_OP_MODE:Int
    Field GL_MATRIX_MODE:Int
    Field GL_MAX_CLIP_PLANES:Int
    Field GL_MODELVIEW_MATRIX:Int
    Field GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES:Int
    Field GL_MODELVIEW_STACK_DEPTH:Int
    Field GL_NORMAL_ARRAY_BUFFER_BINDING:Int
    Field GL_NORMAL_ARRAY_POINTER:Int
    Field GL_NORMAL_ARRAY_STRIDE:Int
    Field GL_NORMAL_ARRAY_TYPE:Int
    Field GL_OPERAND0_ALPHA:Int
    Field GL_OPERAND0_RGB:Int
    Field GL_OPERAND1_ALPHA:Int
    Field GL_OPERAND1_RGB:Int
    Field GL_OPERAND2_ALPHA:Int
    Field GL_OPERAND2_RGB:Int
    Field GL_POINT_DISTANCE_ATTENUATION:Int
    Field GL_POINT_FADE_THRESHOLD_SIZE:Int
    Field GL_POINT_SIZE:Int
    Field GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES:Int
    Field GL_POINT_SIZE_ARRAY_OES:Int
    Field GL_POINT_SIZE_ARRAY_POINTER_OES:Int
    Field GL_POINT_SIZE_ARRAY_STRIDE_OES:Int
    Field GL_POINT_SIZE_ARRAY_TYPE_OES:Int
    Field GL_POINT_SIZE_MAX:Int
    Field GL_POINT_SIZE_MIN:Int
    Field GL_POINT_SPRITE_OES:Int
    Field GL_POLYGON_OFFSET_FACTOR:Int
    Field GL_POLYGON_OFFSET_UNITS:Int
    Field GL_PREVIOUS:Int
    Field GL_PRIMARY_COLOR:Int
    Field GL_PROJECTION_MATRIX:Int
    Field GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES:Int
    Field GL_PROJECTION_STACK_DEPTH:Int
    Field GL_RGB_SCALE:Int
    Field GL_SAMPLE_BUFFERS:Int
    Field GL_SAMPLE_COVERAGE_INVERT:Int
    Field GL_SAMPLE_COVERAGE_VALUE:Int
    Field GL_SAMPLES:Int
    Field GL_SCISSOR_BOX:Int
    Field GL_SHADE_MODEL:Int
    Field GL_SRC0_ALPHA:Int
    Field GL_SRC0_RGB:Int
    Field GL_SRC1_ALPHA:Int
    Field GL_SRC1_RGB:Int
    Field GL_SRC2_ALPHA:Int
    Field GL_SRC2_RGB:Int
    Field GL_STATIC_DRAW:Int
    Field GL_STENCIL_CLEAR_VALUE:Int
    Field GL_STENCIL_FAIL:Int
    Field GL_STENCIL_FUNC:Int
    Field GL_STENCIL_PASS_DEPTH_FAIL:Int
    Field GL_STENCIL_PASS_DEPTH_PASS:Int
    Field GL_STENCIL_REF:Int
    Field GL_STENCIL_VALUE_MASK:Int
    Field GL_STENCIL_WRITEMASK:Int
    Field GL_SUBTRACT:Int
    Field GL_TEXTURE_BINDING_2D:Int
    Field GL_TEXTURE_COORD_ARRAY_BUFFER_BINDING:Int
    Field GL_TEXTURE_COORD_ARRAY_POINTER:Int
    Field GL_TEXTURE_COORD_ARRAY_SIZE:Int
    Field GL_TEXTURE_COORD_ARRAY_STRIDE:Int
    Field GL_TEXTURE_COORD_ARRAY_TYPE:Int
    Field GL_TEXTURE_MATRIX:Int
    Field GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES:Int
    Field GL_TEXTURE_STACK_DEPTH:Int
    Field GL_VERTEX_ARRAY_BUFFER_BINDING:Int
    Field GL_VERTEX_ARRAY_POINTER:Int
    Field GL_VERTEX_ARRAY_SIZE:Int
    Field GL_VERTEX_ARRAY_STRIDE:Int
    Field GL_VERTEX_ARRAY_TYPE:Int
    Field GL_VIEWPORT:Int
    Field GL_WRITE_ONLY:Int

    Function jc:GL11_S()
        If jinst = Null Then
            jinst = New GL11_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.GL_ACTIVE_TEXTURE = 34016
        Self.GL_ADD_SIGNED = 34164
        Self.GL_ALPHA_SCALE = 3356
        Self.GL_ALPHA_TEST_FUNC = 3009
        Self.GL_ALPHA_TEST_REF = 3010
        Self.GL_ARRAY_BUFFER = 34962
        Self.GL_ARRAY_BUFFER_BINDING = 34964
        Self.GL_BLEND_DST = 3040
        Self.GL_BLEND_SRC = 3041
        Self.GL_BUFFER_ACCESS = 35003
        Self.GL_BUFFER_SIZE = 34660
        Self.GL_BUFFER_USAGE = 34661
        Self.GL_CLIENT_ACTIVE_TEXTURE = 34017
        Self.GL_CLIP_PLANE0 = 12288
        Self.GL_CLIP_PLANE1 = 12289
        Self.GL_CLIP_PLANE2 = 12290
        Self.GL_CLIP_PLANE3 = 12291
        Self.GL_CLIP_PLANE4 = 12292
        Self.GL_CLIP_PLANE5 = 12293
        Self.GL_COLOR_ARRAY_BUFFER_BINDING = 34968
        Self.GL_COLOR_ARRAY_POINTER = 32912
        Self.GL_COLOR_ARRAY_SIZE = 32897
        Self.GL_COLOR_ARRAY_STRIDE = 32899
        Self.GL_COLOR_ARRAY_TYPE = 32898
        Self.GL_COLOR_CLEAR_VALUE = 3106
        Self.GL_COLOR_WRITEMASK = 3107
        Self.GL_COMBINE = 34160
        Self.GL_COMBINE_ALPHA = 34162
        Self.GL_COMBINE_RGB = 34161
        Self.GL_CONSTANT = 34166
        Self.GL_COORD_REPLACE_OES = 34914
        Self.GL_CULL_FACE_MODE = 2885
        Self.GL_CURRENT_COLOR = 2816
        Self.GL_CURRENT_NORMAL = 2818
        Self.GL_CURRENT_TEXTURE_COORDS = 2819
        Self.GL_DEPTH_CLEAR_VALUE = 2931
        Self.GL_DEPTH_FUNC = 2932
        Self.GL_DEPTH_RANGE = 2928
        Self.GL_DEPTH_WRITEMASK = 2930
        Self.GL_DOT3_RGB = 34478
        Self.GL_DOT3_RGBA = 34479
        Self.GL_DYNAMIC_DRAW = 35048
        Self.GL_ELEMENT_ARRAY_BUFFER = 34963
        Self.GL_ELEMENT_ARRAY_BUFFER_BINDING = 34965
        Self.GL_FRONT_FACE = 2886
        Self.GL_GENERATE_MIPMAP = 33169
        Self.GL_GENERATE_MIPMAP_HINT = 33170
        Self.GL_INTERPOLATE = 34165
        Self.GL_LINE_WIDTH = 2849
        Self.GL_LOGIC_OP_MODE = 3056
        Self.GL_MATRIX_MODE = 2976
        Self.GL_MAX_CLIP_PLANES = 3378
        Self.GL_MODELVIEW_MATRIX = 2982
        Self.GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES = 35213
        Self.GL_MODELVIEW_STACK_DEPTH = 2979
        Self.GL_NORMAL_ARRAY_BUFFER_BINDING = 34967
        Self.GL_NORMAL_ARRAY_POINTER = 32911
        Self.GL_NORMAL_ARRAY_STRIDE = 32895
        Self.GL_NORMAL_ARRAY_TYPE = 32894
        Self.GL_OPERAND0_ALPHA = 34200
        Self.GL_OPERAND0_RGB = 34192
        Self.GL_OPERAND1_ALPHA = 34201
        Self.GL_OPERAND1_RGB = 34193
        Self.GL_OPERAND2_ALPHA = 34202
        Self.GL_OPERAND2_RGB = 34194
        Self.GL_POINT_DISTANCE_ATTENUATION = 33065
        Self.GL_POINT_FADE_THRESHOLD_SIZE = 33064
        Self.GL_POINT_SIZE = 2833
        Self.GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES = 35743
        Self.GL_POINT_SIZE_ARRAY_OES = 35740
        Self.GL_POINT_SIZE_ARRAY_POINTER_OES = 35212
        Self.GL_POINT_SIZE_ARRAY_STRIDE_OES = 35211
        Self.GL_POINT_SIZE_ARRAY_TYPE_OES = 35210
        Self.GL_POINT_SIZE_MAX = 33063
        Self.GL_POINT_SIZE_MIN = 33062
        Self.GL_POINT_SPRITE_OES = 34913
        Self.GL_POLYGON_OFFSET_FACTOR = 32824
        Self.GL_POLYGON_OFFSET_UNITS = 10752
        Self.GL_PREVIOUS = 34168
        Self.GL_PRIMARY_COLOR = 34167
        Self.GL_PROJECTION_MATRIX = 2983
        Self.GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES = 35214
        Self.GL_PROJECTION_STACK_DEPTH = 2980
        Self.GL_RGB_SCALE = 34163
        Self.GL_SAMPLE_BUFFERS = 32936
        Self.GL_SAMPLE_COVERAGE_INVERT = 32939
        Self.GL_SAMPLE_COVERAGE_VALUE = 32938
        Self.GL_SAMPLES = 32937
        Self.GL_SCISSOR_BOX = 3088
        Self.GL_SHADE_MODEL = 2900
        Self.GL_SRC0_ALPHA = 34184
        Self.GL_SRC0_RGB = 34176
        Self.GL_SRC1_ALPHA = 34185
        Self.GL_SRC1_RGB = 34177
        Self.GL_SRC2_ALPHA = 34186
        Self.GL_SRC2_RGB = 34178
        Self.GL_STATIC_DRAW = 35044
        Self.GL_STENCIL_CLEAR_VALUE = 2961
        Self.GL_STENCIL_FAIL = 2964
        Self.GL_STENCIL_FUNC = 2962
        Self.GL_STENCIL_PASS_DEPTH_FAIL = 2965
        Self.GL_STENCIL_PASS_DEPTH_PASS = 2966
        Self.GL_STENCIL_REF = 2967
        Self.GL_STENCIL_VALUE_MASK = 2963
        Self.GL_STENCIL_WRITEMASK = 2968
        Self.GL_SUBTRACT = 34023
        Self.GL_TEXTURE_BINDING_2D = 32873
        Self.GL_TEXTURE_COORD_ARRAY_BUFFER_BINDING = 34970
        Self.GL_TEXTURE_COORD_ARRAY_POINTER = 32914
        Self.GL_TEXTURE_COORD_ARRAY_SIZE = 32904
        Self.GL_TEXTURE_COORD_ARRAY_STRIDE = 32906
        Self.GL_TEXTURE_COORD_ARRAY_TYPE = 32905
        Self.GL_TEXTURE_MATRIX = 2984
        Self.GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES = 35215
        Self.GL_TEXTURE_STACK_DEPTH = 2981
        Self.GL_VERTEX_ARRAY_BUFFER_BINDING = 34966
        Self.GL_VERTEX_ARRAY_POINTER = 32910
        Self.GL_VERTEX_ARRAY_SIZE = 32890
        Self.GL_VERTEX_ARRAY_STRIDE = 32892
        Self.GL_VERTEX_ARRAY_TYPE = 32891
        Self.GL_VIEWPORT = 2978
        Self.GL_WRITE_ONLY = 35001
    End Method
End Type

