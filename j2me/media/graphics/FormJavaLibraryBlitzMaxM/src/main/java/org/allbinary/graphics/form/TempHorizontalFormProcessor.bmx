' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses Processor ScrollCurrentSelectionForm Exception

Type TempHorizontalFormProcessor Extends Processor
    Field scrollCurrentSelectionForm_TempHorizontalFormProcessor_t:ScrollCurrentSelectionForm
    

    Method jinit_TempHorizontalFormProcessor:TempHorizontalFormProcessor(scrollCurrentSelectionForm_l:ScrollCurrentSelectionForm)
        Self.jinit_Processor()
        Self.scrollCurrentSelectionForm_TempHorizontalFormProcessor_t = scrollCurrentSelectionForm_l
        Return Self
    End Method
    

    Method process()
        Self.scrollCurrentSelectionForm_TempHorizontalFormProcessor_t.processTempHorizontalForm()
        Self.scrollCurrentSelectionForm_TempHorizontalFormProcessor_t.processor_t = Processor_S.getInstance()
    End Method
End Type

Type TempHorizontalFormProcessor_S
    Global jinst:TempHorizontalFormProcessor_S

    Function jc:TempHorizontalFormProcessor_S()
        If jinst = Null Then
            jinst = New TempHorizontalFormProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

