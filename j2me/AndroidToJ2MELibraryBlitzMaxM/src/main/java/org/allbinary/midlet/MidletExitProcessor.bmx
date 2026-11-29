' Generated Code Do Not Modify
' package org.allbinary.midlet
' juses Processor MIDlet Exception

Type MidletExitProcessor Extends Processor
    Field midlet_MidletExitProcessor_t:MIDlet
    

    Method jinit_MidletExitProcessor:MidletExitProcessor(midlet_l:MIDlet)
        Self.jinit_Processor()
        Self.midlet_MidletExitProcessor_t = midlet_l
        Return Self
    End Method
    

    Method process()
        Self.midlet_MidletExitProcessor_t.exit_()
    End Method
End Type

Type MidletExitProcessor_S
    Global jinst:MidletExitProcessor_S

    Function jc:MidletExitProcessor_S()
        If jinst = Null Then
            jinst = New MidletExitProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

