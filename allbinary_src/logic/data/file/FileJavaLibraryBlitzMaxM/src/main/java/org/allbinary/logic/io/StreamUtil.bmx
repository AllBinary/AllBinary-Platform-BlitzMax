' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses LogUtil OutputStream InputStream Exception ByteArrayOutputStream CommonStrings Closeable

Type StreamUtil Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StreamUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StreamUtil:StreamUtil()
        Self.jfields_StreamUtil()
        Return Self
    End Method
    

    Method get:OutputStream(inputStream_l:InputStream, outputStream_l:OutputStream, buffer:Int[])
        Local len_:Int = 0
        #jl1
        While jr_true
            len_ = inputStream_l.read(buffer, 0, buffer.Length)
            If len_ <> -1 Then
            Else
                Exit jl1
            End If
            outputStream_l.write(buffer, 0, len_)
        Wend
        Return outputStream_l
    End Method
    

    Method getByteArray:Int[](inputStream_l:InputStream, outputStream2:ByteArrayOutputStream, byteArray:Int[])
        Local outputStream_l:ByteArrayOutputStream = outputStream2
        Try
            Self.get(inputStream_l, outputStream_l, byteArray)
            Return outputStream_l.toByteArray()
        Catch e:Exception
            Throw e
        Finally
            Self.close(outputStream_l)
        End Try
        Return Null
    End Method
    

    Method close:Int(closeable_l:Closeable)
        Try
            If closeable_l <> Null Then
                closeable_l.close()
            End If
            Return True
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.CLOSE, e)
            Return False
        End Try
        Return False
    End Method
End Type

Type StreamUtil_S
    Global jinst:StreamUtil_S
    Field instance:StreamUtil

    Function jc:StreamUtil_S()
        If jinst = Null Then
            jinst = New StreamUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StreamUtil.jinit_StreamUtil()
    End Method
    

    Function getInstance:StreamUtil()
        Return StreamUtil_S.jc().instance
    End Function
End Type

