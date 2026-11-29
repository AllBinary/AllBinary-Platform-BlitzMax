' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses Processor ScrollCurrentSelectionForm Exception

Type HorizontalFormProcessor Extends Processor
    Field scrollCurrentSelectionForm_HorizontalFormProcessor_t:ScrollCurrentSelectionForm
    

    Method jinit_HorizontalFormProcessor:HorizontalFormProcessor(scrollCurrentSelectionForm_l:ScrollCurrentSelectionForm)
        Self.jinit_Processor()
        Self.scrollCurrentSelectionForm_HorizontalFormProcessor_t = scrollCurrentSelectionForm_l
        Return Self
    End Method
    

    Method process()
        Self.scrollCurrentSelectionForm_HorizontalFormProcessor_t.processHorizontalForm()
        Self.scrollCurrentSelectionForm_HorizontalFormProcessor_t.processor_t = Processor_S.getInstance()
    End Method
End Type

Type HorizontalFormProcessor_S
    Global jinst:HorizontalFormProcessor_S

    Function jc:HorizontalFormProcessor_S()
        If jinst = Null Then
            jinst = New HorizontalFormProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

