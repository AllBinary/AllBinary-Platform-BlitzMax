' Generated Code Do Not Modify
' package org.allbinary.game.layer.resources
' juses LogUtil Exception ImageCache BaseResourceAnimationInterfaceFactoryInterfaceFactory

Type OnDemandResources Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OnDemandResources()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_OnDemandResources:OnDemandResources()
        Self.jfields_OnDemandResources()
        Return Self
    End Method
    

    Method waitFor()
    End Method
    

    Method init()
    End Method
    

    Method initAt:Int(imageCache_l:ImageCache, resourceAnimationInterfaceFactoryInterfaceFactory:BaseResourceAnimationInterfaceFactoryInterfaceFactory, portion:Int, loadingString:String, index:Int)
        Return 0
    End Method
End Type

Type OnDemandResources_S
    Global jinst:OnDemandResources_S
    Field NULL_ON_DEMAND_RESOURCES:OnDemandResources

    Function jc:OnDemandResources_S()
        If jinst = Null Then
            jinst = New OnDemandResources_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_ON_DEMAND_RESOURCES = New OnDemandResources.jinit_OnDemandResources()
    End Method
End Type

