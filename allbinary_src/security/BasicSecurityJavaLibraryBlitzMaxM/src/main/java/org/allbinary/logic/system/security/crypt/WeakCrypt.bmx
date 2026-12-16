' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.crypt
' juses TsUtil AbCrypt KeySpecFactory CommonStrings PreLogUtil Exception DatabaseEncoder StringUtil

Type WeakCrypt Extends JObject
    Field tsUtil_WeakCrypt_t:TsUtil
    Field abCrypt_WeakCrypt_t:AbCrypt

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WeakCrypt()
        Self.tsUtil_WeakCrypt_t = TsUtil_S.getInstance()
        Self.abCrypt_WeakCrypt_t = New AbCrypt.jinit_AbCrypt(KeySpecFactory_S.getInstance().DES)
    End Method
    

    Method jinit_WeakCrypt:WeakCrypt(key:Int)
        Self.jfields_WeakCrypt()
        Try
            Self.abCrypt_WeakCrypt_t.init(WeakCrypt_S.jc().keys[key])
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            PreLogUtil_S.putOE(commonStrings_l.EXCEPTION_t, Self, "SuperCrypt(key)", e)
        End Try
        Return Self
    End Method
    

    Method encrypt:String(value:String)
        Try
            Local crypted:Int[] = Self.abCrypt_WeakCrypt_t.encrypt(Self.tsUtil_WeakCrypt_t.getByteArray(value))
            Return DatabaseEncoder_S.encode(crypted)
        Catch e:Exception
            PreLogUtil_S.putOE("Encrypt Failed", Self, "encrypt", e)
            Return StringUtil_S.getInstance().EMPTY_STRING
        End Try
        Return ""
    End Method
    

    Method decrypt:String(value:String)
        Try
            Local decrypted:Int[] = Self.abCrypt_WeakCrypt_t.decrypt(DatabaseEncoder_S.decode(value))
            Return JR.newString(decrypted)
        Catch e:Exception
            PreLogUtil_S.putOE("decrypt Failed", Self, "decrypt", e)
            Return StringUtil_S.getInstance().EMPTY_STRING
        End Try
        Return ""
    End Method
End Type

Type WeakCrypt_S
    Global jinst:WeakCrypt_S
    Field keys:String[]
    Field KEYMAX:Int

    Function jc:WeakCrypt_S()
        If jinst = Null Then
            jinst = New WeakCrypt_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.keys = [String("qwres6qewrupoi1132790jfahleavi89398"), String("143uk32lngf8675gt1tv9214uvt924ut9u9"), String("12kvjlvlkv11445v12951v512v9m51295v1"), String("gampipoiupg4g43y5u238tu2485u20u0932"), String("a93u5uu02s2d2g3259u4395u409u093u9vu"), String("nlkxzj90je3mln9l8l89qjf0j3v50j23r9j"), String("2lk5fn5j23nr8f0233vq35n23jn58vhy843"), String("9q24334m598t092tkn2iv0982456n425j9g"), String("5m9uvmt9436243m5v34g09d43i52ki35g99"), String("n123lr1iubiu2br32lv32rbu23b32ub2rlb"), String("va0u0iovji2ojpvj2oij22poiu4ov2uv28v"), String("bkk80gn2v9uc902340ut209pcup0u09utc9"), String("mn32m32neee23c42fn32nf3mf2n3fn2m3fm"), String("zcxpozo3423voizupovsijevnv3n33o33n3"), String("v0345324thv93h03893893vh893v8h3vhzz"), String("v8na898v8wyef9ty39yv98yaw39yeeyf8ye"), String("45zd36d34jg09434hfshp8uj9sy8s7cyr78"), String("b098yy0908vdvh983b2lb327980a76s5e5e"), String("v90y9v9p8y3r98pagsdgsagyr6y3985yhfh"), String("vblkzhhzp8yvzi8u4t9856456zy3rv8a388"), String("da7696023rgf28dssfa98asd879hg32hewe"), String("afo7d6ffkjb3jr3i34gb24ytuvu3jr3uryf"), String("4gijvqo8vq984hv984hj5j3511h832hf833")]
        Self.KEYMAX = WeakCrypt_S.jc().keys.Length
    End Method
End Type

