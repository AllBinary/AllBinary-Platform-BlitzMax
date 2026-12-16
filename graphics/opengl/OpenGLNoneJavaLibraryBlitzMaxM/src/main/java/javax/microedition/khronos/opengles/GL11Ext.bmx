' Generated Code Do Not Modify
' package javax.microedition.khronos.opengles
' juses GL FloatBuffer IntBuffer ShortBuffer Buffer

Interface GL11Ext Extends GL
    Method glTexParameterfv(target:Int, pname:Int, param:Float[], offset:Int)
    Method glCurrentPaletteMatrixOES(matrixpaletteindex:Int)
    Method glDrawTexfOES(x:Float, y:Float, z:Float, width:Float, height:Float)
    Method glDrawTexfvOES(coords:Float[], offset:Int)
    Method glDrawTexfvOES(coords:FloatBuffer)
    Method glDrawTexiOES(x:Int, y:Int, z:Int, width:Int, height:Int)
    Method glDrawTexivOES(coords:Int[], offset:Int)
    Method glDrawTexivOES(coords:IntBuffer)
    Method glDrawTexsOES(x:Int, y:Int, z:Int, width:Int, height:Int)
    Method glDrawTexsvOES(coords:Int[], offset:Int)
    Method glDrawTexsvOES(coords:ShortBuffer)
    Method glDrawTexxOES(x:Int, y:Int, z:Int, width:Int, height:Int)
    Method glDrawTexxvOES(coords:Int[], offset:Int)
    Method glDrawTexxvOES(coords:IntBuffer)
    Method glEnable(cap:Int)
    Method glEnableClientState(array:Int)
    Method glLoadPaletteFromModelViewMatrixOES()
    Method glMatrixIndexPointerOES(size:Int, type_:Int, stride:Int, pointer:Buffer)
    Method glMatrixIndexPointerOES(size:Int, type_:Int, stride:Int, offset:Int)
    Method glWeightPointerOES(size:Int, type_:Int, stride:Int, pointer:Buffer)
    Method glWeightPointerOES(size:Int, type_:Int, stride:Int, offset:Int)
End Interface

Type GL11Ext_S
    Global jinst:GL11Ext_S
    Field GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OES:Int
    Field GL_MATRIX_INDEX_ARRAY_OES:Int
    Field GL_MATRIX_INDEX_ARRAY_POINTER_OES:Int
    Field GL_MATRIX_INDEX_ARRAY_SIZE_OES:Int
    Field GL_MATRIX_INDEX_ARRAY_STRIDE_OES:Int
    Field GL_MATRIX_INDEX_ARRAY_TYPE_OES:Int
    Field GL_MATRIX_PALETTE_OES:Int
    Field GL_MAX_PALETTE_MATRICES_OES:Int
    Field GL_MAX_VERTEX_UNITS_OES:Int
    Field GL_TEXTURE_CROP_RECT_OES:Int
    Field GL_WEIGHT_ARRAY_BUFFER_BINDING_OES:Int
    Field GL_WEIGHT_ARRAY_OES:Int
    Field GL_WEIGHT_ARRAY_POINTER_OES:Int
    Field GL_WEIGHT_ARRAY_SIZE_OES:Int
    Field GL_WEIGHT_ARRAY_STRIDE_OES:Int
    Field GL_WEIGHT_ARRAY_TYPE_OES:Int

    Function jc:GL11Ext_S()
        If jinst = Null Then
            jinst = New GL11Ext_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OES = 35742
        Self.GL_MATRIX_INDEX_ARRAY_OES = 34884
        Self.GL_MATRIX_INDEX_ARRAY_POINTER_OES = 34889
        Self.GL_MATRIX_INDEX_ARRAY_SIZE_OES = 34886
        Self.GL_MATRIX_INDEX_ARRAY_STRIDE_OES = 34888
        Self.GL_MATRIX_INDEX_ARRAY_TYPE_OES = 34887
        Self.GL_MATRIX_PALETTE_OES = 34880
        Self.GL_MAX_PALETTE_MATRICES_OES = 34882
        Self.GL_MAX_VERTEX_UNITS_OES = 34468
        Self.GL_TEXTURE_CROP_RECT_OES = 35741
        Self.GL_WEIGHT_ARRAY_BUFFER_BINDING_OES = 34974
        Self.GL_WEIGHT_ARRAY_OES = 34477
        Self.GL_WEIGHT_ARRAY_POINTER_OES = 34476
        Self.GL_WEIGHT_ARRAY_SIZE_OES = 34475
        Self.GL_WEIGHT_ARRAY_STRIDE_OES = 34474
        Self.GL_WEIGHT_ARRAY_TYPE_OES = 34473
    End Method
End Type

