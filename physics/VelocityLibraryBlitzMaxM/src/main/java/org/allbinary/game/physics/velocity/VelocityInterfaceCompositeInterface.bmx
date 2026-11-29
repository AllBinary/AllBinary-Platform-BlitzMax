' Generated Code Do Not Modify
' package org.allbinary.game.physics.velocity
' juses BasicVelocityProperties

Interface VelocityInterfaceCompositeInterface
    Method getVelocityProperties:BasicVelocityProperties()
End Interface

Type VelocityInterfaceCompositeInterface_S
    Global jinst:VelocityInterfaceCompositeInterface_S

    Function jc:VelocityInterfaceCompositeInterface_S()
        If jinst = Null Then
            jinst = New VelocityInterfaceCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

