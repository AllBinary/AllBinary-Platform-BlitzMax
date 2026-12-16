' Generated Code Do Not Modify
' package org.allbinary.game.layer.unit
' juses AnimationInterfaceFactoryInterface BasicColorFactory NullRotationAnimationFactory FeaturedAnimationInterfaceFactoryInterfaceFactory BasicGameResources BasicColor Exception

Type DecalAnimationInterfaceFactory Extends JObject

    Method jinit_DecalAnimationInterfaceFactory:DecalAnimationInterfaceFactory()
        Return Self
    End Method
    

    Method getAnimationFactory:AnimationInterfaceFactoryInterface(basicGameResources_l:BasicGameResources, basicColor_l:BasicColor)
        Local animationInterfaceFactoryInterface_l:AnimationInterfaceFactoryInterface
        If basicColor_l = BasicColorFactory_S.getInstance().RED Then
            animationInterfaceFactoryInterface_l = FeaturedAnimationInterfaceFactoryInterfaceFactory_S.getInstance().get(basicGameResources_l.RESOURCE)
        Else
            animationInterfaceFactoryInterface_l = AnimationInterfaceFactoryInterface(NullRotationAnimationFactory_S.getFactoryInstance())
        End If
        Return animationInterfaceFactoryInterface_l
    End Method
End Type

Type DecalAnimationInterfaceFactory_S
    Global jinst:DecalAnimationInterfaceFactory_S
    Field instance:DecalAnimationInterfaceFactory

    Function jc:DecalAnimationInterfaceFactory_S()
        If jinst = Null Then
            jinst = New DecalAnimationInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DecalAnimationInterfaceFactory.jinit_DecalAnimationInterfaceFactory()
    End Method
    

    Function getInstance:DecalAnimationInterfaceFactory()
        Return DecalAnimationInterfaceFactory_S.jc().instance
    End Function
End Type

