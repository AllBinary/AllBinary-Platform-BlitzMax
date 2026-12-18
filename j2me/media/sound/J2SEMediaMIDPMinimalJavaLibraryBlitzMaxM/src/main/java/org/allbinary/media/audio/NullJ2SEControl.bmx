' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses SampledControl SampledControl_Type

Type NullJ2SEControl Extends SampledControl
    

    Method jinit_NullJ2SEControl:NullJ2SEControl(type__l:SampledControl_Type)
        Self.jinit_SampledControl(type__l)
        Return Self
    End Method
End Type

Type NullJ2SEControl_S
    Global jinst:NullJ2SEControl_S

    Function jc:NullJ2SEControl_S()
        If jinst = Null Then
            jinst = New NullJ2SEControl_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

