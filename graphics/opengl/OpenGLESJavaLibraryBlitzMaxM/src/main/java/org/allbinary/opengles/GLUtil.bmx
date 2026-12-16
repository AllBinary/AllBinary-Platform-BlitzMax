' Generated Code Do Not Modify
' package org.allbinary.opengles
' juses ByteBuffer FloatBuffer ByteOrder Buffer JMath

Type GLUtil Extends JObject
    Field BYTES_PER_FLOAT_GLUtil:Int
    Field NULL_FLOAT_BUFFER:FloatBuffer

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GLUtil()
        Self.BYTES_PER_FLOAT_GLUtil = 4
        Self.NULL_FLOAT_BUFFER = ByteBuffer_S.allocateDirect(0).asFloatBuffer()
    End Method

    Method jinit_GLUtil:GLUtil()
        Self.jfields_GLUtil()
        Return Self
    End Method
    

    Method makeFloatBuffer3:FloatBuffer(p_a:Float, p_b:Float, p_c:Float)
        Local b:ByteBuffer = ByteBuffer(ByteBuffer_S.allocateDirect(3 * Self.BYTES_PER_FLOAT_GLUtil))
        b.order(ByteOrder_S.nativeOrder())
        Local buffer_l:FloatBuffer = FloatBuffer(b.asFloatBuffer())
        buffer_l.put(p_a)
        buffer_l.put(p_b)
        buffer_l.put(p_c)
        Self.position(buffer_l, 0)
        Return buffer_l
    End Method
    

    Method makeFloatBuffer4:FloatBuffer(p_a:Float, p_b:Float, p_c:Float, p_d:Float)
        Local b:ByteBuffer = ByteBuffer(ByteBuffer_S.allocateDirect(4 * Self.BYTES_PER_FLOAT_GLUtil))
        b.order(ByteOrder_S.nativeOrder())
        Local buffer_l:FloatBuffer = FloatBuffer(b.asFloatBuffer())
        buffer_l.put(p_a)
        buffer_l.put(p_b)
        buffer_l.put(p_c)
        buffer_l.put(p_d)
        Self.position(buffer_l, 0)
        Return buffer_l
    End Method
    

    Method makeFloatBuffer:FloatBuffer(byteBuffer_l:ByteBuffer)
        Local b:ByteBuffer = ByteBuffer(ByteBuffer_S.allocateDirect(byteBuffer_l.limit() * Self.BYTES_PER_FLOAT_GLUtil))
        b.order(ByteOrder_S.nativeOrder())
        Local buffer_l:FloatBuffer = FloatBuffer(b.asFloatBuffer())
        Local unsigned:Int = 0
        Local v:Float = 0.0:Float
        #jl1
        While byteBuffer_l.hasRemaining()
            unsigned = (Int(byteBuffer_l.get())) & $FF
            v = (Float(unsigned)) / 255.0:Float
            buffer_l.put(v)
        Wend
        Self.position(buffer_l, 0)
        Return buffer_l
    End Method
    

    Method position:Buffer(buffer_l:Buffer, newPosition:Int)
        Return buffer_l.position(newPosition)
    End Method
    

    Method rotateUVs(uvs:Float[], angleDegrees:Float, pivotU:Float, pivotV:Float)
        Local angleRad:Double = JMath_S.toRadians(Double(angleDegrees))
        Local cosA:Double = JMath_S.cos(angleRad)
        Local sinA:Double = JMath_S.sin(angleRad)
        If 1 Then
            Local i:Int = 0
            #jl2
            While i < uvs.Length
            Local u:Float = uvs[i]
            Local v:Float = uvs[i + 1]
            Local du:Float = u - pivotU
            Local dv:Float = v - pivotV
            Local ru:Float = Float(((Double(du) * cosA) - (Double(dv) * sinA))) + pivotU
            Local rv:Float = Float(((Double(du) * sinA) + (Double(dv) * cosA))) + pivotV
            uvs[i] = ru
            uvs[i + 1] = rv
                i :+ 2
            Wend
        End If
    End Method
End Type

Type GLUtil_S
    Global jinst:GLUtil_S
    Field instance:GLUtil

    Function jc:GLUtil_S()
        If jinst = Null Then
            jinst = New GLUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GLUtil.jinit_GLUtil()
    End Method
    

    Function getInstance:GLUtil()
        Return GLUtil_S.jc().instance
    End Function
End Type

