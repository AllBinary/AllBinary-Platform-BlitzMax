' Generated Code Do Not Modify
' package org.allbinary.game.init
' juses GameInitializationInterface

Interface GameInitializationInterfaceFactoryInterface
    Method getInstance:GameInitializationInterface()
End Interface

Type GameInitializationInterfaceFactoryInterface_S
    Global jinst:GameInitializationInterfaceFactoryInterface_S

    Function jc:GameInitializationInterfaceFactoryInterface_S()
        If jinst = Null Then
            jinst = New GameInitializationInterfaceFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

