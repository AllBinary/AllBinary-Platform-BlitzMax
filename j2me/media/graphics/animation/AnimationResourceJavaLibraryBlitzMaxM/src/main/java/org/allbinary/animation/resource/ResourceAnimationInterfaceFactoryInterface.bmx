' Generated Code Do Not Modify
' package org.allbinary.animation.resource
' juses BasicAnimationInterfaceFactoryInterface Exception

Interface ResourceAnimationInterfaceFactoryInterface
    Method getBasicAnimationInterfaceFactoryInstance:BasicAnimationInterfaceFactoryInterface(resource:String)
End Interface

Type ResourceAnimationInterfaceFactoryInterface_S
    Global jinst:ResourceAnimationInterfaceFactoryInterface_S

    Function jc:ResourceAnimationInterfaceFactoryInterface_S()
        If jinst = Null Then
            jinst = New ResourceAnimationInterfaceFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

