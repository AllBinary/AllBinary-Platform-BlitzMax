' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.crypt.jcehelper
' juses CryptInterface TsUtil BaseSecretComposite CommonStrings Security BouncyCastleProvider PreLogUtil Exception KeySpecFactory KeySpec SecretKeyFactory SecretKey Cipher SecretComposite NullUtil

Type AbCrypt Extends JObject Implements CryptInterface
    Field tsUtil_AbCrypt_t:TsUtil
    Field secretComposite_AbCrypt:BaseSecretComposite
    Field algorithm_AbCrypt:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbCrypt()
        Self.tsUtil_AbCrypt_t = TsUtil_S.getInstance()
        Self.secretComposite_AbCrypt = BaseSecretComposite_S.jc().NULL_SECRET_COMPOSITE
    End Method
    

    Method jinit_AbCrypt:AbCrypt(algorithm:String)
        Self.jfields_AbCrypt()
        Self.algorithm_AbCrypt = algorithm
        Return Self
    End Method
    

    Method init(keyAsString:String)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Try
            Try
                Security_S.addProvider(New BouncyCastleProvider.jinit_BouncyCastleProvider())
            Catch e:Exception
                PreLogUtil_S.putOE(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.INIT, e)
            End Try
            Local key:Int[] = Self.tsUtil_AbCrypt_t.getByteArray(keyAsString)
            Local keySpec_l:KeySpec = KeySpecFactory_S.getInstance().getInstance(Self.algorithm_AbCrypt, key)
            Local keyFactory:SecretKeyFactory = SecretKeyFactory(SecretKeyFactory_S.getInstance(Self.algorithm_AbCrypt))
            Local secretKey_l:SecretKey = SecretKey(keyFactory.generateSecret(keySpec_l))
            Local cipher_l:Cipher = Cipher(Cipher_S.getInstance(Self.algorithm_AbCrypt))
            Self.secretComposite_AbCrypt = New SecretComposite.jinit_SecretComposite(secretKey_l, cipher_l, key)
        Catch e:Exception
            PreLogUtil_S.putOE("init Failed", Self, commonStrings_l.INIT, e)
        End Try
    End Method
    

    Method encrypt:Int[](array:Int[])
        Try
            Return Self.secretComposite_AbCrypt.encrypt(array)
        Catch e:Exception
            PreLogUtil_S.putOE("Encrypt Failed", Self, "encrypt", e)
            Return NullUtil_S.getInstance().NULL_BYTE_ARRAY
        End Try
        Return Null
    End Method
    

    Method decrypt:Int[](array:Int[])
        Try
            Return Self.secretComposite_AbCrypt.decrypt(array)
        Catch e:Exception
            PreLogUtil_S.putOE("decrypt Failed", Self, "decrypt", e)
            Return NullUtil_S.getInstance().NULL_BYTE_ARRAY
        End Try
        Return Null
    End Method
End Type

Type AbCrypt_S
    Global jinst:AbCrypt_S

    Function jc:AbCrypt_S()
        If jinst = Null Then
            jinst = New AbCrypt_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

