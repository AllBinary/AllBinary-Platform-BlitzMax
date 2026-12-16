' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.crypt.jcehelper
' juses CryptInterface ByteUtil NullUtil TsUtil CommonStrings PreLogUtil Exception

Type BasicCrypt Extends JObject Implements CryptInterface
    Field byteUtil_BasicCrypt_t:ByteUtil
    Field key_BasicCrypt_t:Int[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicCrypt()
        Self.byteUtil_BasicCrypt_t = ByteUtil_S.getInstance()
    End Method
    

    Method jinit_BasicCrypt:BasicCrypt(keyAsString:String)
        Self.jfields_BasicCrypt()
        Local key:Int[] = NullUtil_S.getInstance().NULL_BYTE_ARRAY
        Try
            key = TsUtil_S.getInstance().getByteArray(keyAsString)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            PreLogUtil_S.putOE(commonStrings_l.EXCEPTION_t, Self, "AbCrypt(alg,key)", e)
        End Try
        Self.key_BasicCrypt_t = key
        Return Self
    End Method
    

    Method encrypt:Int[](array:Int[])
        Try
            Return Self.mutilate(array)
        Catch e:Exception
            PreLogUtil_S.putOE("Encrypt Failed", Self, "encrypt", e)
            Return NullUtil_S.getInstance().NULL_BYTE_ARRAY
        End Try
        Return Null
    End Method
    

    Method decrypt:Int[](array:Int[])
        Try
            Return Self.mutilate(array)
        Catch e:Exception
            PreLogUtil_S.putOE("decrypt Failed", Self, "decrypt", e)
            Return NullUtil_S.getInstance().NULL_BYTE_ARRAY
        End Try
        Return Null
    End Method
    

    Method mutilate:Int[](array:Int[])
        Local value:Int = 0
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < Self.key_BasicCrypt_t.Length
            value = Self.key_BasicCrypt_t[index]
            array = Self.byteUtil_BasicCrypt_t.xor(array, value)
                index :+ 1
            Wend
        End If
        Return array
    End Method
End Type

Type BasicCrypt_S
    Global jinst:BasicCrypt_S

    Function jc:BasicCrypt_S()
        If jinst = Null Then
            jinst = New BasicCrypt_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

