' Generated Code Do Not Modify
' package org.allbinary.animation.resource
' juses ResourceAnimationInterfaceFactoryInterface RectangleResourceFactoryInterface GameFeatureControlledInterface ABHashtable

Interface FeatureResourceAnimationInterfaceFactoryInterface Extends ResourceAnimationInterfaceFactoryInterface, RectangleResourceFactoryInterface, GameFeatureControlledInterface
    Method getHashtable:ABHashtable()
End Interface

Type FeatureResourceAnimationInterfaceFactoryInterface_S
    Global jinst:FeatureResourceAnimationInterfaceFactoryInterface_S

    Function jc:FeatureResourceAnimationInterfaceFactoryInterface_S()
        If jinst = Null Then
            jinst = New FeatureResourceAnimationInterfaceFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

