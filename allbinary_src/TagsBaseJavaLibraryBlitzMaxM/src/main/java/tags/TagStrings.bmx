' Generated Code Do Not Modify
' package tags
' juses

Type TagStrings Extends JObject
    Field DO_START_TAG:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TagStrings()
        Self.DO_START_TAG = "doStartTag"
    End Method

    Method jinit_TagStrings:TagStrings()
        Self.jfields_TagStrings()
        Return Self
    End Method
End Type

Type TagStrings_S
    Global jinst:TagStrings_S
    Field instance:TagStrings

    Function jc:TagStrings_S()
        If jinst = Null Then
            jinst = New TagStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TagStrings.jinit_TagStrings()
    End Method
    

    Function getInstance:TagStrings()
        Return TagStrings_S.jc().instance
    End Function
End Type

