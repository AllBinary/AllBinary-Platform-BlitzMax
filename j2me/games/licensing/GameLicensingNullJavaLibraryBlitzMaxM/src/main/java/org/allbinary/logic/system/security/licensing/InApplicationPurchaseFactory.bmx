' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses LockableFeature StringUtil

Type InApplicationPurchaseFactory Extends JObject
    

    Method jinit_InApplicationPurchaseFactory:InApplicationPurchaseFactory()
        Return Self
    End Method
    

    Method init(anyType:Object, stateObject:Object)
    End Method
    

    Method onCreate(anyType:Object, stateObject:Object)
    End Method
    

    Method onStart()
    End Method
    

    Method onResult(requestCode:Int, resultCode:Int, data:Object)
    End Method
    

    Method onSaveState(anyType:Object)
    End Method
    

    Method onStop()
    End Method
    

    Method onDestroy()
    End Method
    

    Method purchase(lockableFeature_l:LockableFeature)
    End Method
    

    Method isPurchased:Int(lockableFeature_l:LockableFeature)
        Return False
    End Method
    

    Method add(lockableFeature_l:LockableFeature)
    End Method
    

    Method getUserName:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method isEnabled:Int()
        Return False
    End Method
End Type

Type InApplicationPurchaseFactory_S
    Global jinst:InApplicationPurchaseFactory_S
    Field instance:InApplicationPurchaseFactory

    Function jc:InApplicationPurchaseFactory_S()
        If jinst = Null Then
            jinst = New InApplicationPurchaseFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New InApplicationPurchaseFactory.jinit_InApplicationPurchaseFactory()
    End Method
    

    Function getInstance:InApplicationPurchaseFactory()
        Return InApplicationPurchaseFactory_S.jc().instance
    End Function
End Type

