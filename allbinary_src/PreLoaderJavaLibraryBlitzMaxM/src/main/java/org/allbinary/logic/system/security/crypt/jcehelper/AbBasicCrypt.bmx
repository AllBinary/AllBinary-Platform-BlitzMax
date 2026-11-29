' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.crypt.jcehelper
' juses CryptInterface Cipher SecretKey CommonStrings PreLogUtil Exception SunJCE Provider Security KeySpecFactory KeySpec SecretKeyFactory

Type AbBasicCrypt Extends JObject Implements CryptInterface
    Field cipher_AbBasicCrypt_t:Cipher
    Field secretKey_AbBasicCrypt_t:SecretKey
    Field algorithm_AbBasicCrypt:String
    Field key_AbBasicCrypt:Int[]
    

    Method jinit_AbBasicCrypt:AbBasicCrypt(algorithm:String, key:String)
        Try
            Self.algorithm_AbBasicCrypt = algorithm
            Self.key_AbBasicCrypt = JR.string_getBytes(key)
            Self.init()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            PreLogUtil_S.putOE(commonStrings_l.EXCEPTION, Self, "AbCrypt(alg,key)", e)
        End Try
        Return Self
    End Method
    

    Method init()
        Try
            Local sunJce_l:Provider = New SunJCE.jinit_SunJCE()
            Security_S.addProvider(sunJce_l)
            Local keySpec_l:KeySpec = KeySpecFactory_S.getInstance().getInstance(Self.algorithm_AbBasicCrypt, Self.key_AbBasicCrypt)
            Local keyFactory:SecretKeyFactory = SecretKeyFactory_S.getInstance(Self.algorithm_AbBasicCrypt)
            Self.secretKey_AbBasicCrypt_t = keyFactory.generateSecret(keySpec_l)
            Self.cipher_AbBasicCrypt_t = Cipher_S.getInstance(Self.algorithm_AbBasicCrypt)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            PreLogUtil_S.putOE("init Failed", Self, commonStrings_l.INIT, e)
        End Try
    End Method
    

    Method encrypt:Int[](array:Int[])
        Try
            Self.cipher_AbBasicCrypt_t.init(Cipher_S.jc().ENCRYPT_MODE, Self.secretKey_AbBasicCrypt_t)
            Local ivArray:Int[] = Self.secretKey_AbBasicCrypt_t.getEncoded()
            Local encrypted:Int[] = Self.cipher_AbBasicCrypt_t.doFinal(array)
            Local result:Int[] = New Int[ivArray.Length + encrypted.Length]
            PreLogUtil_S.put("ivArray Length: " + String(ivArray.Length), Self, "encrypt")
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < ivArray.Length
                result[index] = ivArray[index]
                    index :+ 1
                Wend
            End If
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < encrypted.Length
                result[index + ivArray.Length] = encrypted[index]
                    index :+ 1
                Wend
            End If
            Return result
        Catch e:Exception
            PreLogUtil_S.putOE("Encrypt Failed", Self, "encrypt", e)
            Return Null
        End Try
        Return Null
    End Method
    

    Method decrypt:Int[](array:Int[])
        Try
            Self.cipher_AbBasicCrypt_t.init(Cipher_S.jc().DECRYPT_MODE, Self.secretKey_AbBasicCrypt_t)
            Local ivArray:Int[] = New Int[8]
            If 1 Then
                Local index:Int = 0
                #jl3
                While index < 8
                ivArray[index] = array[index]
                    index :+ 1
                Wend
            End If
            PreLogUtil_S.put("ivArray Length: " + String(ivArray.Length), Self, "encrypt")
            Local result:Int[] = New Int[array.Length - ivArray.Length]
            If 1 Then
                Local index:Int = ivArray.Length
                #jl4
                While index < array.Length
                result[index - ivArray.Length] = array[index]
                    index :+ 1
                Wend
            End If
            Local decrypted:Int[] = Self.cipher_AbBasicCrypt_t.doFinal(result)
            Return result
        Catch e:Exception
            PreLogUtil_S.putOE("decrypt Failed", Self, "decrypt", e)
            Return Null
        End Try
        Return Null
    End Method
End Type

Type AbBasicCrypt_S
    Global jinst:AbBasicCrypt_S

    Function jc:AbBasicCrypt_S()
        If jinst = Null Then
            jinst = New AbBasicCrypt_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

