' Generated Code Do Not Modify
' package org.allbinary.game.health
' juses OpenGLFeatureUtil HealthBar HealthBarTwodAnimation FeaturedAnimationInterfaceFactoryInterfaceFactory Health HealthBarAnimationInterfaceFactory AllBinaryLayer Exception

Type HealthBarFactory Extends JObject

    Method jinit_HealthBarFactory:HealthBarFactory()
        Return Self
    End Method
    

    Method getInstance:HealthBar(layerInterface:AllBinaryLayer, healthInterface:Health, location:Int, direction:Int)
        If OpenGLFeatureUtil_S.getInstance().isAnyThreed() Then
            Local featuredAnimationInterfaceFactoryInterfaceFactory_l:FeaturedAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory_S.getInstance()
            Local healthBarAnimationInterfaceFactory_l:HealthBarAnimationInterfaceFactory = HealthBarAnimationInterfaceFactory(featuredAnimationInterfaceFactoryInterfaceFactory_l.get(Health_S.jc().NAME))
            Return New HealthBar.jinit_HealthBar(layerInterface, healthInterface, healthBarAnimationInterfaceFactory_l.getInstanceByLocation(layerInterface, location), direction)
        Else
            Return New HealthBar.jinit_HealthBar(layerInterface, healthInterface, New HealthBarTwodAnimation.jinit_HealthBarTwodAnimation(layerInterface, location), direction)
        End If
        Return Null
    End Method
End Type

Type HealthBarFactory_S
    Global jinst:HealthBarFactory_S

    Function jc:HealthBarFactory_S()
        If jinst = Null Then
            jinst = New HealthBarFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

