' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses Processor ScrollCurrentSelectionForm Exception

Type VerticalFormProcessor Extends Processor
    Field scrollCurrentSelectionForm_VerticalFormProcessor_t:ScrollCurrentSelectionForm
    

    Method jinit_VerticalFormProcessor:VerticalFormProcessor(scrollCurrentSelectionForm_l:ScrollCurrentSelectionForm)
        Self.jinit_Processor()
        Self.scrollCurrentSelectionForm_VerticalFormProcessor_t = scrollCurrentSelectionForm_l
        Return Self
    End Method
    

    Method process()
        Self.scrollCurrentSelectionForm_VerticalFormProcessor_t.processVerticalForm()
        Self.scrollCurrentSelectionForm_VerticalFormProcessor_t.processor_t = Processor_S.getInstance()
    End Method
End Type

Type VerticalFormProcessor_S
    Global jinst:VerticalFormProcessor_S

    Function jc:VerticalFormProcessor_S()
        If jinst = Null Then
            jinst = New VerticalFormProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

