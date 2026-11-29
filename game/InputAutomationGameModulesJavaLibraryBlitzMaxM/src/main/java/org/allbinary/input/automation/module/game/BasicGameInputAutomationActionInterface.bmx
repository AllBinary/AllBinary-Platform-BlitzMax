' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.game
' juses InputAutomationActionInterface Rectangle Exception

Interface BasicGameInputAutomationActionInterface Extends InputAutomationActionInterface
    Method attack(rectangle_l:Rectangle)
    Method target(rectangle_l:Rectangle)
End Interface

Type BasicGameInputAutomationActionInterface_S
    Global jinst:BasicGameInputAutomationActionInterface_S

    Function jc:BasicGameInputAutomationActionInterface_S()
        If jinst = Null Then
            jinst = New BasicGameInputAutomationActionInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

