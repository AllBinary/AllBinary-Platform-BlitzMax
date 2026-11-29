' Generated Code Do Not Modify
' package org.allbinary
' juses R

Type AndroidResources Extends JObject
    Field drawable_t:R_drawable
    Field id_t:R_id
    Field layout_t:R_layout
    Field raw_t:R_raw
    Field string__t:R_string

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AndroidResources()
        Self.drawable_t = New drawable.jinit_drawable()
        Self.id_t = New id.jinit_id()
        Self.layout_t = New layout.jinit_layout()
        Self.raw_t = New raw.jinit_raw()
        Self.string__t = New string_.jinit_string_()
    End Method

    Method jinit_AndroidResources:AndroidResources()
        Self.jfields_AndroidResources()
        Return Self
    End Method
End Type

Type AndroidResources_S
    Global jinst:AndroidResources_S
    Field instance:AndroidResources

    Function jc:AndroidResources_S()
        If jinst = Null Then
            jinst = New AndroidResources_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AndroidResources.jinit_AndroidResources()
    End Method
    

    Function getInstance:AndroidResources()
        Return AndroidResources_S.jc().instance
    End Function
End Type

