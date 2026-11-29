' Generated Code Do Not Modify
' package tags.generic
' juses TransformTag LogUtil LogConfigTypes LogConfigTypeFactory InputOutputTypeData

Type GenericViewTag Extends TransformTag
    ' logUtil is the field of TransformTag
    Field output_GenericViewTag:String
    Field file_GenericViewTag:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GenericViewTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_GenericViewTag:GenericViewTag()
        Self.jinit_TransformTag()
        Self.jfields_GenericViewTag()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method setOutput(value:String)
        Self.output_GenericViewTag = value
        Self.getPropertiesHashMap().put(InputOutputTypeData_S.getInstance().NAME, Self.output_GenericViewTag)
    End Method
    

    Method setFile(value:String)
        Self.file_GenericViewTag = value
        Self.getPropertiesHashMap().put(InputOutputTypeData_S.getInstance().FILE, Self.file_GenericViewTag)
    End Method
End Type

Type GenericViewTag_S
    Global jinst:GenericViewTag_S

    Function jc:GenericViewTag_S()
        If jinst = Null Then
            jinst = New GenericViewTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

