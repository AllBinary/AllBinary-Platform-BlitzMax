' Generated Code Do Not Modify
' package org.allbinary.game.resource
' juses LogUtil CommonStrings FeaturedAnimationInterfaceFactoryInterfaceFactory FeaturedResourceFactory FeaturedResourceRelativeRelationshipFactory Exception

Type FeatureResourceInitializationUtil Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FeatureResourceInitializationUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_FeatureResourceInitializationUtil:FeatureResourceInitializationUtil()
        Self.jfields_FeatureResourceInitializationUtil()
        Return Self
    End Method
    

    Method init(level:Int)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Self.logUtil_t.putF(commonStrings_l.START, Self, commonStrings_l.INIT)
        Local featuredResourceFactory_l:FeaturedResourceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory_S.getInstance()
        featuredResourceFactory_l.init(level)
        FeaturedResourceRelativeRelationshipFactory_S.getInstance().init(level)
    End Method
End Type

Type FeatureResourceInitializationUtil_S
    Global jinst:FeatureResourceInitializationUtil_S
    Field instance:FeatureResourceInitializationUtil

    Function jc:FeatureResourceInitializationUtil_S()
        If jinst = Null Then
            jinst = New FeatureResourceInitializationUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New FeatureResourceInitializationUtil.jinit_FeatureResourceInitializationUtil()
    End Method
    

    Function getInstance:FeatureResourceInitializationUtil()
        Return FeatureResourceInitializationUtil_S.jc().instance
    End Function
End Type

