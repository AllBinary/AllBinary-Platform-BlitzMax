' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.generic.page
' juses PageView ValidationComponentInterface LogUtil LogConfigTypes LogConfigTypeFactory TransformInfoInterface Exception JBoolean TransformInfoEntityBuilder TransformInfoEntity TransformInfoObjectConfigInterface BasicArrayList TransformInfo StringMaker TransformInfoHttpInterface StdUtil HashMap TitleData PageValidation DomDocumentHelper Document XmlDocumentHelper CustomizerUtil Node

Type PageValidationView Extends PageView Implements ValidationComponentInterface
    ' logUtil is the field of PageView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PageValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PageValidationView:PageValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_PageView(transformInfoInterface_l)
        Self.jfields_PageValidationView()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("View Name: " + transformInfoInterface_l.getName(), Self, "PageViewValidation()")
        End If
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            Local isValid:JBoolean = JBoolean_S.jc().TRUE_
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.IS_VALID)
            End If
            Local transformInfoEntityInterface:TransformInfoEntity = TransformInfoEntityBuilder_S.getInstance()
            Local pageObjectConfigInterface:TransformInfoObjectConfigInterface = Self.getTransformInfoInterface().getObjectConfigInterface()
            Local allViewsToBeModifiedVector:BasicArrayList = pageObjectConfigInterface.getGroupTransforms()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Views To Be Modified: " + String(allViewsToBeModifiedVector.size()), Self, "get(transformInfoInterface)")
            End If
            Local size:Int = allViewsToBeModifiedVector.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local transformInfoInterface_l:TransformInfo = TransformInfo(allViewsToBeModifiedVector.get(index))
                Local viewNameOfViewToBeModified:String = transformInfoInterface_l.getName()
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                    stringBuffer.append(Self.getTransformInfoInterface().getName())
                    stringBuffer.append(" is modifying view: ")
                    stringBuffer.append(viewNameOfViewToBeModified)
                    Self.logUtil_t.putF(stringBuffer.toString(), Self, "insert()")
                End If
                Local httpTransformInfoInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(Self.getTransformInfoInterface())
                Local specifiedTransformInfoInterface:TransformInfoInterface = transformInfoEntityInterface.get(viewNameOfViewToBeModified, httpTransformInfoInterface.getPropertiesHashMap(), httpTransformInfoInterface.getPageContext())
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                    stringBuffer.append(Self.getTransformInfoInterface().getName())
                    stringBuffer.append(" is adding data to view: ")
                    stringBuffer.append(viewNameOfViewToBeModified)
                    Self.logUtil_t.putF(stringBuffer.toString(), Self, "insert()")
                End If
                Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
                Local title:String = (specifiedTransformInfoInterface.getName())[(Self.getTransformInfoInterface().getStoreName()).Length..]
                If (title).Compare("index") = 0 Then
                    hashMap_l.put(TitleData_S.getInstance().TEXT, Self.getTransformInfoInterface().getStoreName() + " - Home Page")
                Else
                    hashMap_l.put(TitleData_S.getInstance().TEXT, (Self.getTransformInfoInterface().getStoreName() + " -") + title)
                End If
                Local pageValidation_l:PageValidation = New PageValidation.jinit_PageValidation(hashMap_l)
                If pageValidation_l.isValid() = JBoolean_S.jc().FALSE_ Then
                    isValid = JBoolean_S.jc().FALSE_
                End If
                If isValid = JBoolean_S.jc().TRUE_ Then
                    Local document_l:Document = DomDocumentHelper_S.create()
                    document_l.appendChild(pageValidation_l.toXmlNode(document_l))
                    Local documentString:String = XmlDocumentHelper_S.toString(document_l)
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                        stringBuffer.append(viewNameOfViewToBeModified)
                        stringBuffer.append(" is changing data in ")
                        stringBuffer.append(specifiedTransformInfoInterface.getDataFilePath().toString())
                        stringBuffer.append(" to the following data:~n")
                        stringBuffer.append(documentString)
                        Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_t.IS_VALID)
                    End If
                    CustomizerUtil_S.getInstance().write(specifiedTransformInfoInterface, documentString)
                End If
                    index :+ 1
                Wend
            End If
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
            Local transformInfoEntityInterface:TransformInfoEntity = TransformInfoEntityBuilder_S.getInstance()
            Local objectConfig:TransformInfoObjectConfigInterface = Self.getTransformInfoInterface().getObjectConfigInterface()
            Local httpTransformInfoInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(Self.getTransformInfoInterface())
            Local allViewsToBeModifiedVector:BasicArrayList = objectConfig.getGroupTransforms()
            Local size:Int = allViewsToBeModifiedVector.size()
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < size
                Local transformInfoInterface_l:TransformInfo = TransformInfo(allViewsToBeModifiedVector.get(index))
                Local viewNameOfViewToBeModified:String = transformInfoInterface_l.getName()
                Local specifiedTransformInfoInterface:TransformInfoInterface = transformInfoEntityInterface.get(viewNameOfViewToBeModified, httpTransformInfoInterface.getPropertiesHashMap(), httpTransformInfoInterface.getPageContext())
                Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
                Local title:String = (specifiedTransformInfoInterface.getName())[(Self.getTransformInfoInterface().getStoreName()).Length..]
                If (title).Compare("index") = 0 Then
                    hashMap_l.put(TitleData_S.getInstance().TEXT, Self.getTransformInfoInterface().getStoreName() + " - Home Page")
                Else
                    hashMap_l.put(TitleData_S.getInstance().TEXT, (Self.getTransformInfoInterface().getStoreName() + " -") + title)
                End If
                Local pageValidation_l:PageValidation = New PageValidation.jinit_PageValidation(hashMap_l)
                If pageValidation_l.isValid() = JBoolean_S.jc().FALSE_ Then
                    stringBuffer.append("TransformInfo Name for PageValidation:" + specifiedTransformInfoInterface.getName())
                    stringBuffer.append("PageValidation:" + JR.str(hashMap_l))
                    stringBuffer.append("PageValidation Info:" + pageValidation_l.validationInfo())
                End If
                    index :+ 1
                Wend
            End If
            Return stringBuffer.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to generate validation error info", Self, "validationInfo()", e)
            End If
            Return "An auto generated page name was invalid."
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

Type PageValidationView_S
    Global jinst:PageValidationView_S

    Function jc:PageValidationView_S()
        If jinst = Null Then
            jinst = New PageValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

