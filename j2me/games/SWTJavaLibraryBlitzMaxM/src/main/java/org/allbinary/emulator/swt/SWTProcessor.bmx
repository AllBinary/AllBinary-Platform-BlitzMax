' Generated Code Do Not Modify
' package org.allbinary.emulator.swt
' juses NullRunnable Runnable SwtDisplay

Type SWTProcessor Extends JObject
    Field runnable_t:Runnable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SWTProcessor()
        Self.runnable_t = NullRunnable_S.getInstance()
    End Method
    

    Method jinit_SWTProcessor:SWTProcessor()
        Self.jfields_SWTProcessor()
        Return Self
    End Method
    

    Method process(display_l:SwtDisplay)
        display_l.sleep()
    End Method
End Type

Type SWTProcessor_S
    Global jinst:SWTProcessor_S
    Field instance:SWTProcessor

    Function jc:SWTProcessor_S()
        If jinst = Null Then
            jinst = New SWTProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SWTProcessor.jinit_SWTProcessor()
    End Method
    

    Function getInstance:SWTProcessor()
        Return SWTProcessor_S.jc().instance
    End Function
End Type

