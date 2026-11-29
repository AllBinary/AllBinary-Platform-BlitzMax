' Generated Code Do Not Modify
' package org.allbinary.init.crypt.jcehelper
' juses LogUtil TsUtil ByteArrayOutputStream ByteArrayInputStream InputStream CryptInterface Exception

Type BasicCryptUtil Extends JObject
    Field logUtil_t:LogUtil
    Field tsUtil_BasicCryptUtil_t:TsUtil
    Field XML_START_BasicCryptUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicCryptUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.tsUtil_BasicCryptUtil_t = TsUtil_S.getInstance()
        Self.XML_START_BasicCryptUtil = "<?xml"
    End Method

    Method jinit_BasicCryptUtil:BasicCryptUtil()
        Self.jfields_BasicCryptUtil()
        Return Self
    End Method
    

    Method getDecryptedInputStream:InputStream(inputStream_l:InputStream, cryptInterface_l:CryptInterface)
        Local buffer:ByteArrayOutputStream = New ByteArrayOutputStream.jinit_ByteArrayOutputStream()
        Local ch:Int = 0
        #jl1
        While jr_true
            ch = inputStream_l.read()
            If ch = -1 Then
                Exit jl1
            End If
            buffer.write(ch)
        Wend
        Local decrypted:Int[] = cryptInterface_l.decrypt(buffer.toByteArray())
        Local decryptedString:String = JR.newString(decrypted)
        Local index:Int = JR.indexOf(decryptedString, Self.XML_START_BasicCryptUtil)
        If index > 0 Then
            decryptedString = (decryptedString)[index..]
        End If
        Return New ByteArrayInputStream.jinit_ByteArrayInputStream(Self.tsUtil_BasicCryptUtil_t.getByteArray(decryptedString))
    End Method
End Type

Type BasicCryptUtil_S
    Global jinst:BasicCryptUtil_S
    Field instance:BasicCryptUtil

    Function jc:BasicCryptUtil_S()
        If jinst = Null Then
            jinst = New BasicCryptUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BasicCryptUtil.jinit_BasicCryptUtil()
    End Method
    

    Function getInstance:BasicCryptUtil()
        Return BasicCryptUtil_S.jc().instance
    End Function
End Type

