' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.includes.style.theme
' juses ThemeCustomizerView ValidationComponentInterface LogUtil TransformInfoInterface Exception JBoolean StoreThemeCategoryFactory CategoryFactoryInterface CategoryLoaderFactory CategoryLoaderInterface StoreThemeCategoryInterface CategoryInterface StoreThemeCategoryPathValidationView DomNodeInterface DomDocumentHelper Document XmlDocumentHelper LogConfigTypes LogConfigTypeFactory StringMaker Node

Type EditThemeValidationView Extends ThemeCustomizerView Implements ValidationComponentInterface
    ' logUtil is the field of ThemeCustomizerView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_EditThemeValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_EditThemeValidationView:EditThemeValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_ThemeCustomizerView(transformInfoInterface_l)
        Self.jfields_EditThemeValidationView()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            Local isValid:JBoolean = JBoolean_S.jc().TRUE_
            Local categoryFactoryInterface_l:CategoryFactoryInterface = New StoreThemeCategoryFactory.jinit_StoreThemeCategoryFactory(Self.getTransformInfoInterface())
            Local categoryLoaderInterface_l:CategoryLoaderInterface = CategoryLoaderFactory_S.getInstance(categoryFactoryInterface_l)
            Local rootStoreThemeCategoryInterface:StoreThemeCategoryInterface = StoreThemeCategoryInterface(categoryFactoryInterface_l.getRootInstance())
            Local storeThemeCategoryInterface_l:StoreThemeCategoryInterface = StoreThemeCategoryInterface(categoryLoaderInterface_l.getAll(CategoryInterface(rootStoreThemeCategoryInterface)))
            Self.validationInterface_t = New StoreThemeCategoryPathValidationView.jinit_StoreThemeCategoryPathValidationView(StoreThemeCategoryInterface(storeThemeCategoryInterface_l))
            isValid = Self.validationInterface_t.isValid()
            Local domNodeInterface_l:DomNodeInterface = DomNodeInterface(Self.validationInterface_t)
            Local document_l:Document = DomDocumentHelper_S.create()
            document_l.appendChild(domNodeInterface_l.toXmlNode(document_l))
            Local documentString:String = XmlDocumentHelper_S.toString(document_l)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.putF("Setting Data: " + documentString, Self, Self.commonStrings_t.CONSTRUCTOR)
            End If
            Self.getTransformInfoInterface().setData(documentString)
            Return isValid
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to validate", Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(Self.validationInterface_t.validationInfo())
            Return stringBuffer.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to generate validation error info", Self, "validationInfo()", e)
            End If
            Return "Error Getting Validation Info"
        End Try
        Return ""
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type EditThemeValidationView_S
    Global jinst:EditThemeValidationView_S

    Function jc:EditThemeValidationView_S()
        If jinst = Null Then
            jinst = New EditThemeValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

