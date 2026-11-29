' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses LockableFeature

Interface ThirdPartyInApplicationPurchaseInterface
    Method isPurchased:Int(lockableFeature_l:LockableFeature)
    Method onCreate(anyType:Object, stateObject:Object)
    Method onDestroy()
    Method onStart()
    Method onActivityResult(requestCode:Int, resultCode:Int, dataObject:Object)
    Method onSaveInstanceState(anyType:Object)
    Method onStop()
    Method requestPurchase(lockableFeature_l:LockableFeature)
    Method requestReceipts()
    Method add(lockableFeature_l:LockableFeature)
    Method getUserName:String()
    Method isEnabled:Int()
End Interface

Type ThirdPartyInApplicationPurchaseInterface_S
    Global jinst:ThirdPartyInApplicationPurchaseInterface_S

    Function jc:ThirdPartyInApplicationPurchaseInterface_S()
        If jinst = Null Then
            jinst = New ThirdPartyInApplicationPurchaseInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

