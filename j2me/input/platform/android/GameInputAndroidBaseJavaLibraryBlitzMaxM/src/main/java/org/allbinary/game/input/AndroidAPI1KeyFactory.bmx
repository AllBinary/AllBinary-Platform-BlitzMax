' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses AndroidKeyFactory NullUtil

Type AndroidAPI1KeyFactory Extends AndroidKeyFactory
    

    Method jinit_AndroidAPI1KeyFactory:AndroidAPI1KeyFactory()
        Self.jinit_AndroidKeyFactory()
        Return Self
    End Method
End Type

Type AndroidAPI1KeyFactory_S
    Global jinst:AndroidAPI1KeyFactory_S
    Field instance:Object

    Function jc:AndroidAPI1KeyFactory_S()
        If jinst = Null Then
            jinst = New AndroidAPI1KeyFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:AndroidAPI1KeyFactory()
        If AndroidAPI1KeyFactory_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            AndroidAPI1KeyFactory_S.jc().instance = New AndroidAPI1KeyFactory.jinit_AndroidAPI1KeyFactory()
        End If
        Return AndroidAPI1KeyFactory(AndroidAPI1KeyFactory_S.jc().instance)
    End Function
End Type

