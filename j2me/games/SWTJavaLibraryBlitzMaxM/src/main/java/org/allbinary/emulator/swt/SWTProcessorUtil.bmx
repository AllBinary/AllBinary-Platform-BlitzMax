' Generated Code Do Not Modify
' package org.allbinary.emulator.swt
' juses SWTProcessor

Type SWTProcessorUtil Extends JObject
    Field swtProcessor_t:SWTProcessor

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SWTProcessorUtil()
        Self.swtProcessor_t = SWTProcessor_S.getInstance()
    End Method

    Method jinit_SWTProcessorUtil:SWTProcessorUtil()
        Self.jfields_SWTProcessorUtil()
        Return Self
    End Method
End Type

Type SWTProcessorUtil_S
    Global jinst:SWTProcessorUtil_S
    Field instance:SWTProcessorUtil

    Function jc:SWTProcessorUtil_S()
        If jinst = Null Then
            jinst = New SWTProcessorUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SWTProcessorUtil.jinit_SWTProcessorUtil()
    End Method
    

    Function getInstance:SWTProcessorUtil()
        Return SWTProcessorUtil_S.jc().instance
    End Function
End Type

