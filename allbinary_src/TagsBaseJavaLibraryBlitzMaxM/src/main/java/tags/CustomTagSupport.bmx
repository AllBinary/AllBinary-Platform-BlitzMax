' Generated Code Do Not Modify
' package tags
' juses TagSupport CommonStrings TagStrings

Type CustomTagSupport Extends TagSupport
    Field commonStrings_t:CommonStrings
    Field tagStrings_t:TagStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CustomTagSupport()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.tagStrings_t = TagStrings_S.getInstance()
    End Method

    Method jinit_CustomTagSupport:CustomTagSupport()
        Self.jinit_TagSupport()
        Self.jfields_CustomTagSupport()
        Return Self
    End Method
End Type

Type CustomTagSupport_S
    Global jinst:CustomTagSupport_S

    Function jc:CustomTagSupport_S()
        If jinst = Null Then
            jinst = New CustomTagSupport_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

