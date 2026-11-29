' Generated Code Do Not Modify
' package views.compound
' juses HttpStoreComponentView LogUtil TransformInfoInterface Exception XmlDocumentHelper CompoundTransform LogConfigTypes LogConfigTypeFactory

Type CompoundComponentView Extends HttpStoreComponentView
    ' logUtil is the field of HttpStoreComponentView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CompoundComponentView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CompoundComponentView:CompoundComponentView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_CompoundComponentView()
        Return Self
    End Method
    

    Method view:String()
        Try
            Local success:String = XmlDocumentHelper_S.toString(Self.getDoc())
            Local result:String = New CompoundTransform.jinit_CompoundTransform(Self.getTransformInfoInterface()).translate(success)
            Return result
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type CompoundComponentView_S
    Global jinst:CompoundComponentView_S

    Function jc:CompoundComponentView_S()
        If jinst = Null Then
            jinst = New CompoundComponentView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

