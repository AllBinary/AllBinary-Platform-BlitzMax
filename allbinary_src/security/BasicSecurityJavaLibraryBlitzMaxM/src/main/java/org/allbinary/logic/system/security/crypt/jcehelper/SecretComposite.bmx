' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.crypt.jcehelper
' juses BaseSecretComposite ByteUtil Cipher SecretKey Exception

Type SecretComposite Extends BaseSecretComposite
    Field byteUtil_SecretComposite_t:ByteUtil
    Field cipher_SecretComposite_t:Cipher
    Field secretKey_SecretComposite_t:SecretKey
    Field key_SecretComposite_t:Int[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SecretComposite()
        Self.byteUtil_SecretComposite_t = ByteUtil_S.getInstance()
    End Method
    

    Method jinit_SecretComposite:SecretComposite(secretKey_l:SecretKey, cipher_l:Cipher, key:Int[])
        Self.jinit_BaseSecretComposite()
        Self.jfields_SecretComposite()
        Self.secretKey_SecretComposite_t = secretKey_l
        Self.cipher_SecretComposite_t = cipher_l
        Self.key_SecretComposite_t = key
        Return Self
    End Method
    

    Method encrypt:Int[](array:Int[])
        array = Self.mutilate(array)
        Self.cipher_SecretComposite_t.init(Cipher_S.jc().ENCRYPT_MODE, Self.secretKey_SecretComposite_t)
        Return Self.cipher_SecretComposite_t.doFinal(array)
    End Method
    

    Method decrypt:Int[](array:Int[])
        Self.cipher_SecretComposite_t.init(Cipher_S.jc().DECRYPT_MODE, Self.secretKey_SecretComposite_t)
        Return Self.mutilate(Self.cipher_SecretComposite_t.doFinal(array))
    End Method
    

    Method mutilate:Int[](array:Int[])
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < Self.key_SecretComposite_t.Length
            Local value:Int = Self.key_SecretComposite_t[index]
            If (value < 8) And (value > 0) Then
                array = Self.byteUtil_SecretComposite_t.xorByte(array, value)
            End If
                index :+ 1
            Wend
        End If
        Return array
    End Method
End Type

Type SecretComposite_S
    Global jinst:SecretComposite_S

    Function jc:SecretComposite_S()
        If jinst = Null Then
            jinst = New SecretComposite_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

