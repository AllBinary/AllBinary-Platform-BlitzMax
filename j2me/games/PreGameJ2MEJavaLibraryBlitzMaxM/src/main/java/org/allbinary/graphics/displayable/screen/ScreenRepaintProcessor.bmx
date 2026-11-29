' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable.screen
' juses Processor Displayable ScreenRepaintUtil Exception

Type ScreenRepaintProcessor Extends Processor
    Field displayable_ScreenRepaintProcessor_t:Displayable
    

    Method jinit_ScreenRepaintProcessor:ScreenRepaintProcessor(displayable_l:Displayable)
        Self.jinit_Processor()
        Self.displayable_ScreenRepaintProcessor_t = displayable_l
        Return Self
    End Method
    

    Method process()
        ScreenRepaintUtil_S.repaint(Self.displayable_ScreenRepaintProcessor_t)
    End Method
End Type

Type ScreenRepaintProcessor_S
    Global jinst:ScreenRepaintProcessor_S

    Function jc:ScreenRepaintProcessor_S()
        If jinst = Null Then
            jinst = New ScreenRepaintProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

