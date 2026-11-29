' Generated Code Do Not Modify
' package org.allbinary.game.init
' juses AbeClientInformationInterface CommandListener Exception

Interface GameInitializationInterface
    Method init(abeClientInformation:AbeClientInformationInterface, commandListener_l:CommandListener, level:Int)
End Interface

Type GameInitializationInterface_S
    Global jinst:GameInitializationInterface_S

    Function jc:GameInitializationInterface_S()
        If jinst = Null Then
            jinst = New GameInitializationInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

