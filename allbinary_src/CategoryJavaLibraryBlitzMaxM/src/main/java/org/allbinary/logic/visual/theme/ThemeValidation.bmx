' Generated Code Do Not Modify
' package org.allbinary.logic.visual.theme
' juses ThemeInterface ValidationInterface DomNodeInterface CompositeTransformInfoInterface LogUtil CommonStrings TransformInfoInterface AbPath AbPathData PathUtil CssStyleValidation Exception ThemeData StringUtil LogConfigTypes LogConfigTypeFactory StringMaker HashMap DomSearchHelper Node DomData DomNodeHelper StoreThemeCategoryInterface StoreThemeCategoryFactory CategoryFactoryInterface CategoryLoaderFactory CategoryLoaderInterface CategoryData CryptFileReader DomDocumentHelper Document JBoolean StringValidationUtil AbSqlData BasicArrayListD BasicArrayList StdUtil ModDomHelper

Type ThemeValidation Extends JObject Implements ThemeInterface, ValidationInterface, DomNodeInterface, CompositeTransformInfoInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field transformInfoInterface_ThemeValidation_t:TransformInfoInterface
    Field styleValidationInterface_ThemeValidation:ValidationInterface
    Field themeName_ThemeValidation:String
    Field themePreviewImageName_ThemeValidation:String
    Field webAppAbPath_ThemeValidation:AbPath
    Field categoryAbPath_ThemeValidation:AbPath
    Field fileAbPath_ThemeValidation:AbPath

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ThemeValidation()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_ThemeValidation:ThemeValidation(transformInfoInterface_l:TransformInfoInterface, cssStyleValidation_l:CssStyleValidation, categoryThemePath:String)
        Self.jfields_ThemeValidation()
        Self.transformInfoInterface_ThemeValidation_t = transformInfoInterface_l
        Local pathData:AbPathData = AbPathData_S.getInstance()
        Local pathUtil_l:PathUtil = PathUtil_S.getInstance()
        Self.categoryAbPath_ThemeValidation = pathUtil_l.removeNameFromPath(categoryThemePath)
        Self.themeName_ThemeValidation = pathData.getNameFromPath(categoryThemePath)
        Self.styleValidationInterface_ThemeValidation = cssStyleValidation_l
        Self.init()
        Return Self
    End Method
    

    Method jinit_ThemeValidation:ThemeValidation(transformInfoInterface_l:TransformInfoInterface, hashMap_l:HashMap)
        Self.jfields_ThemeValidation()
        Self.transformInfoInterface_ThemeValidation_t = transformInfoInterface_l
        Local categoryThemeAbPath:AbPath = New AbPath.jinit_AbPath(String(hashMap_l.get(ThemeData_S.getInstance().PATH)), StringUtil_S.getInstance().EMPTY_STRING)
        Local pathData:AbPathData = AbPathData_S.getInstance()
        Local pathUtil_l:PathUtil = PathUtil_S.getInstance()
        Self.categoryAbPath_ThemeValidation = pathUtil_l.removeNameFromPath(categoryThemeAbPath.toString())
        Self.themeName_ThemeValidation = pathData.getNameFromPath(categoryThemeAbPath.toString())
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("CategoryThemePath: ")
            stringBuffer.append(categoryThemeAbPath.toString())
            stringBuffer.append(" & CategoryPath: ")
            stringBuffer.append(Self.categoryAbPath_ThemeValidation.toString())
            stringBuffer.append(" & ThemeName: ")
            stringBuffer.append(Self.themeName_ThemeValidation)
            Self.logUtil_t.putF("Http Request Constructor", Self, stringBuffer.toString())
        End If
        Self.init()
        Return Self
    End Method
    

    Method jinit_ThemeValidation:ThemeValidation(storeThemeCategoryInterface_l:StoreThemeCategoryInterface, node_l:Node)
        Self.jfields_ThemeValidation()
        Self.transformInfoInterface_ThemeValidation_t = storeThemeCategoryInterface_l.getTransformInfoInterface()
        Self.categoryAbPath_ThemeValidation = storeThemeCategoryInterface_l.getPath()
        Local themeNameNode:Node = DomSearchHelper_S.getNode(ThemeData_S.getInstance().NAME, node_l.getChildNodes())
        Local valueNode:Node = DomSearchHelper_S.getNode(DomData_S.jc().VALUE, themeNameNode.getChildNodes())
        Self.themeName_ThemeValidation = DomNodeHelper_S.getTextNodeValue(valueNode)
        Local previewImageNameNode:Node = DomSearchHelper_S.getNode(ThemeData_S.getInstance().PREVIEW_IMAGE_NAME, node_l.getChildNodes())
        Local previewImageNameValueNode:Node = DomSearchHelper_S.getNode(DomData_S.jc().VALUE, previewImageNameNode.getChildNodes())
        Self.themePreviewImageName_ThemeValidation = DomNodeHelper_S.getTextNodeValue(previewImageNameValueNode)
        Self.webAppAbPath_ThemeValidation = storeThemeCategoryInterface_l.getWebAppPath()
        Self.init(storeThemeCategoryInterface_l)
        Return Self
    End Method
    

    Method init()
        Local categoryFactoryInterface_l:CategoryFactoryInterface = New StoreThemeCategoryFactory.jinit_StoreThemeCategoryFactory(Self.getTransformInfoInterface())
        Local categoryLoaderInterface_l:CategoryLoaderInterface = CategoryLoaderFactory_S.getInstance(categoryFactoryInterface_l)
        Local rootStoreThemeCategoryInterface:StoreThemeCategoryInterface = StoreThemeCategoryInterface(categoryFactoryInterface_l.getRootInstance())
        Self.init(rootStoreThemeCategoryInterface)
    End Method
    

    Method init(storeThemeCategoryInterface_l:StoreThemeCategoryInterface)
        Self.fileAbPath_ThemeValidation = New AbPath.jinit_AbPath(storeThemeCategoryInterface_l.getRootFilePath().toString() + Self.categoryAbPath_ThemeValidation.toString(), StringUtil_S.getInstance().EMPTY_STRING)
        Self.webAppAbPath_ThemeValidation = storeThemeCategoryInterface_l.getWebAppPath()
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Self.transformInfoInterface_ThemeValidation_t
    End Method
    

    Method getName:String()
        Return Self.themeName_ThemeValidation
    End Method
    

    Method getPreviewImageName:String()
        Return Self.themePreviewImageName_ThemeValidation
    End Method
    

    Method getPreviewImagePath:String()
        Return (Self.webAppAbPath_ThemeValidation.toString() + Self.categoryAbPath_ThemeValidation.toString())
    End Method
    

    Method getPath:String()
        Return Self.categoryAbPath_ThemeValidation.toString()
    End Method
    

    Method getCssStyleValidation:CssStyleValidation()
        If Self.styleValidationInterface_ThemeValidation = Null Then
            Local cssStyleFileAbPath:AbPath = New AbPath.jinit_AbPath(Self.fileAbPath_ThemeValidation.toString(), (Self.themeName_ThemeValidation + AbPathData_S.getInstance().EXTENSION_SEP) + CategoryData_S.getInstance().UNCRYPTED_EXTENSION)
            Local cryptFileReader_l:CryptFileReader = New CryptFileReader.jinit_CryptFileReader(CategoryData_S.getInstance().UNCRYPTED_EXTENSION, CategoryData_S.getInstance().ENCRYPTED_EXTENSION)
            Local document_l:Document = DomDocumentHelper_S.create(cryptFileReader_l.get(cssStyleFileAbPath))
            Self.styleValidationInterface_ThemeValidation = New CssStyleValidation.jinit_CssStyleValidation(document_l)
        End If
        Return CssStyleValidation(Self.styleValidationInterface_ThemeValidation)
    End Method
    

    Method isValid:JBoolean()
        Try
            Local isValid:JBoolean = JBoolean_S.jc().TRUE_
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.IS_VALID)
            End If
            If (Not StringValidationUtil_S.getInstance().isValidRequired(Self.categoryAbPath_ThemeValidation.toString(), AbSqlData_S.jc().MINSTRING, AbSqlData_S.jc().MAXSTRING)) Then
                isValid = JBoolean_S.jc().FALSE_
            End If
            If (Not StringValidationUtil_S.getInstance().isValidRequired(Self.themeName_ThemeValidation, AbSqlData_S.jc().MINSTRING, AbSqlData_S.jc().MAXSTRING)) Then
                isValid = JBoolean_S.jc().FALSE_
            End If
            If (Not Self.getCssStyleValidation().isValid().booleanValue()) Then
                isValid = JBoolean_S.jc().FALSE_
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("End: " + JR.str(isValid), Self, Self.commonStrings_t.IS_VALID)
            End If
            Return isValid
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put("Failed to validate form", Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Theme Validation Error")
            Return stringBuffer.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to generate validation error info", Self, "validationInfo()", e)
            End If
            Return "Error Validating Form"
        End Try
        Return ""
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method getKey:Object()
        Return Self.getName()
    End Method
    

    Method toVector:BasicArrayList()
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        vector.add(Self.getName())
        vector.add(Self.getPath())
        vector.add(Self.getPreviewImageName())
        vector.add(Self.getPreviewImagePath())
        Return vector
    End Method
    

    Method toHashMap:HashMap()
        Local themeData_l:ThemeData = ThemeData_S.getInstance()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(themeData_l.NAME, Self.getName())
        hashMap_l.put(themeData_l.PATH, Self.getPath())
        hashMap_l.put(themeData_l.PREVIEW_IMAGE_NAME, Self.getPreviewImageName())
        hashMap_l.put(themeData_l.PREVIEW_IMAGE_PATH, Self.getPreviewImagePath())
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = ModDomHelper_S.createNameValueNodes(document_l, ThemeData_S.getInstance().NAME, Self.toHashMap())
        Local domNodeInterface_l:DomNodeInterface = DomNodeInterface(Self.getCssStyleValidation())
        node_l.appendChild(domNodeInterface_l.toXmlNode(document_l))
        Return node_l
    End Method
End Type

Type ThemeValidation_S
    Global jinst:ThemeValidation_S

    Function jc:ThemeValidation_S()
        If jinst = Null Then
            jinst = New ThemeValidation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

