' Generated Code Do Not Modify
' package org.allbinary.canvas
' juses Exception

Type Processor Extends JObject

    Method jinit_Processor:Processor()
        Return Self
    End Method
    

    Method process()
    End Method
    

    Method processt(timeDelta:Long)
    End Method
End Type

Type Processor_S
    Global jinst:Processor_S
    Field SINGLETON:Processor

    Function jc:Processor_S()
        If jinst = Null Then
            jinst = New Processor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New Processor.jinit_Processor()
    End Method
    

    Function getInstance:Processor()
        Return Processor_S.jc().SINGLETON
    End Function
End Type

