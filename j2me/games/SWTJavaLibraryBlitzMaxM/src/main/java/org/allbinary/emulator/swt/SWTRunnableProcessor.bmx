' Generated Code Do Not Modify
' package org.allbinary.emulator.swt
' juses SWTProcessor SwtDisplay

Type SWTRunnableProcessor Extends SWTProcessor
    

    Method jinit_SWTRunnableProcessor:SWTRunnableProcessor()
        Self.jinit_SWTProcessor()
        Return Self
    End Method
    

    Method process(display_l:SwtDisplay)
        Self.runnable_t.run()
    End Method
End Type

Type SWTRunnableProcessor_S
    Global jinst:SWTRunnableProcessor_S
    Field instanceR:SWTRunnableProcessor

    Function jc:SWTRunnableProcessor_S()
        If jinst = Null Then
            jinst = New SWTRunnableProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceR = New SWTRunnableProcessor.jinit_SWTRunnableProcessor()
    End Method
    

    Function getInstance:SWTRunnableProcessor()
        Return SWTRunnableProcessor_S.jc().instanceR
    End Function
End Type

