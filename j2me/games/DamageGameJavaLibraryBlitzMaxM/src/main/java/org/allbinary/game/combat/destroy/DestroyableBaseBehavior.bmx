' Generated Code Do Not Modify
' package org.allbinary.game.combat.destroy
' juses DestroyableInterface Exception CommonStrings

Type DestroyableBaseBehavior Extends JObject Implements DestroyableInterface

    Method jinit_DestroyableBaseBehavior:DestroyableBaseBehavior()
        Return Self
    End Method
    

    Method getName:String()
        Return JR.className(Self)
    End Method
    

    Method isDestroyed:Int()
        Throw New Exception.jinit_Exception(CommonStrings_S.getInstance().NOT_IMPLEMENTED)
    End Method
    

    Method setDestroyed(destroyed:Int)
    End Method
End Type

Type DestroyableBaseBehavior_S
    Global jinst:DestroyableBaseBehavior_S
    Field instance:DestroyableBaseBehavior

    Function jc:DestroyableBaseBehavior_S()
        If jinst = Null Then
            jinst = New DestroyableBaseBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DestroyableBaseBehavior.jinit_DestroyableBaseBehavior()
    End Method
    

    Function getInstance:DestroyableBaseBehavior()
        Return DestroyableBaseBehavior_S.jc().instance
    End Function
End Type

