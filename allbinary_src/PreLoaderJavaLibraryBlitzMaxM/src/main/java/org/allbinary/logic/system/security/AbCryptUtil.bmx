' Generated Code Do Not Modify
' package org.allbinary.logic.system.security
' juses StreamUtil ByteArrayOutputStream AbCrypt KeySpecFactory InputStream Exception

Type AbCryptUtil Extends JObject
    Field streamUtil_AbCryptUtil_t:StreamUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbCryptUtil()
        Self.streamUtil_AbCryptUtil_t = StreamUtil_S.getInstance()
    End Method
    

    Method jinit_AbCryptUtil:AbCryptUtil()
        Self.jfields_AbCryptUtil()
        Return Self
    End Method
    

    Method decrypt:Int[](inputStream_l:InputStream, key:String)
        Local outputStream:ByteArrayOutputStream = Null
        Try
            outputStream = ByteArrayOutputStream(Self.streamUtil_AbCryptUtil_t.get(inputStream_l, New ByteArrayOutputStream.jinit_ByteArrayOutputStream(), New Int[16384]))
            Local abCrypt_l:AbCrypt = New AbCrypt.jinit_AbCrypt(KeySpecFactory_S.getInstance().DESEDE)
            abCrypt_l.init(key)
            Return abCrypt_l.decrypt(outputStream.toByteArray())
        Finally
            Self.streamUtil_AbCryptUtil_t.close(outputStream)
            Self.streamUtil_AbCryptUtil_t.close(inputStream_l)
        End Try
        Return Null
    End Method
End Type

Type AbCryptUtil_S
    Global jinst:AbCryptUtil_S
    Field instance:AbCryptUtil

    Function jc:AbCryptUtil_S()
        If jinst = Null Then
            jinst = New AbCryptUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AbCryptUtil.jinit_AbCryptUtil()
    End Method
    

    Function getInstance:AbCryptUtil()
        Return AbCryptUtil_S.jc().instance
    End Function
End Type

