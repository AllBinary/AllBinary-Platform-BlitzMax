' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses ThirdPartyInApplicationPurchaseInterface LockableFeature StringUtil

Type ThirdPartyInApplicationPurchase Extends JObject Implements ThirdPartyInApplicationPurchaseInterface

    Method jinit_ThirdPartyInApplicationPurchase:ThirdPartyInApplicationPurchase()
        Return Self
    End Method
    

    Method isPurchased:Int(lockableFeature_l:LockableFeature)
        Return False
    End Method
    

    Method onCreate(anyType:Object, stateObject:Object)
    End Method
    

    Method onDestroy()
    End Method
    

    Method onStart()
    End Method
    

    Method onActivityResult(requestCode:Int, resultCode:Int, dataObject:Object)
    End Method
    

    Method onSaveInstanceState(anyType:Object)
    End Method
    

    Method onStop()
    End Method
    

    Method requestPurchase(lockableFeature_l:LockableFeature)
    End Method
    

    Method requestReceipts()
    End Method
    

    Method add(lockableFeature_l:LockableFeature)
    End Method
    

    Method getUserName:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method isEnabled:Int()
        Return False
    End Method
    

    Method requestProducts()
    End Method
End Type

Type ThirdPartyInApplicationPurchase_S
    Global jinst:ThirdPartyInApplicationPurchase_S

    Function jc:ThirdPartyInApplicationPurchase_S()
        If jinst = Null Then
            jinst = New ThirdPartyInApplicationPurchase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

