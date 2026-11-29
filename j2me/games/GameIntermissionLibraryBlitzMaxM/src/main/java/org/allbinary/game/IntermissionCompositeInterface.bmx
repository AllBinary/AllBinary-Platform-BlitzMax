' Generated Code Do Not Modify
' package org.allbinary.game
' juses IntermissionInterface

Interface IntermissionCompositeInterface
    Method getStartIntermissionInterface:IntermissionInterface()
    Method getEndLevelIntermissionInterface:IntermissionInterface()
End Interface

Type IntermissionCompositeInterface_S
    Global jinst:IntermissionCompositeInterface_S

    Function jc:IntermissionCompositeInterface_S()
        If jinst = Null Then
            jinst = New IntermissionCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

