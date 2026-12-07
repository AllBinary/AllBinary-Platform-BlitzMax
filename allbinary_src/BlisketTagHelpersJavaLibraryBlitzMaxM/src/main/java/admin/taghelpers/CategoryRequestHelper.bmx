' Generated Code Do Not Modify
' package admin.taghelpers
' juses ModifyTable LogUtil PageContext HashMap HttpServletRequest CategoryLoaderInterface CategoryInterface TransformInfoInterface LogConfigTypes LogConfigTypeFactory Exception StringMaker CategoryData Map Set DomDocumentHelper Document DomSearchHelper Node XmlDocumentHelper StoreCategoryFactory StoreFrontData DomNodeHelper StoreFrontFactory StoreFrontInterface TransformInfoBasic CategoryLoaderFactory CategoryComponent StringUtil

Type CategoryRequestHelper Extends ModifyTable
    Field logUtil_t:LogUtil
    Field pageContext_CategoryRequestHelper_t:PageContext
    Field hashMap_CategoryRequestHelper_t:HashMap
    Field request_CategoryRequestHelper:HttpServletRequest
    Field categoryLoaderInterface_CategoryRequestHelper_t:CategoryLoaderInterface
    Field categoryInterface_CategoryRequestHelper_t:CategoryInterface
    Field childCategoryInterface_CategoryRequestHelper:CategoryInterface
    Field transformInfoInterface_CategoryRequestHelper_t:TransformInfoInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CategoryRequestHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CategoryRequestHelper:CategoryRequestHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_ModifyTable()
        Self.jfields_CategoryRequestHelper()
        Try
            Self.request_CategoryRequestHelper = HttpServletRequest(pageContext_l.getRequest())
            Self.pageContext_CategoryRequestHelper_t = pageContext_l
            Self.hashMap_CategoryRequestHelper_t = hashMap_l
            Self.getXmlData()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "CategoryRequestHelper()", e)
            End If
        End Try
        Return Self
    End Method
    

    Method getXmlData()
        Try
            Local map_l:Map = Self.request_CategoryRequestHelper.getParameterMap()
            Local categoryData_l:CategoryData = CategoryData_S.getInstance()
            Local keys:Set = map_l.keySet()
            Local keyArray:Object[] = keys.toArray()
            Local size:Int = keyArray.Length
            If size > 0 Then
                Local xmlRequest:String = String(keyArray[0])
                Local index:Int = 1
                #jl1
                While (index < size) And (Not (xmlRequest).StartsWith(CategoryRequestHelper_S.jc().categoryRequest))
                    xmlRequest = String(keyArray[index])
                    If (xmlRequest).StartsWith(CategoryRequestHelper_S.jc().categoryRequest) Then
                        Exit jl1
                    End If
                Wend
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
                    Self.logUtil_t.putF(xmlRequest, Self, "getXmlData()")
                End If
                Local document_l:Document = DomDocumentHelper_S.create(xmlRequest)
                Local requestNode:Node = DomSearchHelper_S.getNode(categoryData_l.REQUEST, document_l.getChildNodes())
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
                    Self.logUtil_t.putF(XmlDocumentHelper_S.toString(document_l), Self, "getXmlData()")
                End If
                Self.setCategoryLoader(requestNode)
                Local parentCategoryNode:Node = DomSearchHelper_S.getNode(categoryData_l.PARENT, requestNode.getChildNodes())
                Local categoryNode:Node = DomSearchHelper_S.getNode(categoryData_l.NAME, parentCategoryNode.getChildNodes())
                Self.categoryInterface_CategoryRequestHelper_t = jcast_CategoryRequestHelper_categoryinterface(New StoreCategoryFactory.jinit_StoreCategoryFactory(Self.transformInfoInterface_CategoryRequestHelper_t).getRootInstanceFromNode(categoryNode))
                Self.categoryInterface_CategoryRequestHelper_t = Self.categoryLoaderInterface_CategoryRequestHelper_t.get(Self.categoryInterface_CategoryRequestHelper_t)
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
                    Self.categoryInterface_CategoryRequestHelper_t.log()
                    Self.logUtil_t.putF("Loaded Parent Category", Self, "getXmlData()")
                End If
                Local childCategoryNode:Node = DomSearchHelper_S.getNodeNoThrow(categoryData_l.NAME, requestNode.getChildNodes())
                If childCategoryNode <> Null Then
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
                        Self.logUtil_t.putF("Loading Child Category", Self, "getXmlData()")
                    End If
                    Self.childCategoryInterface_CategoryRequestHelper = jcast_CategoryRequestHelper_categoryinterface(New StoreCategoryFactory.jinit_StoreCategoryFactory(Self.transformInfoInterface_CategoryRequestHelper_t).getInstance(childCategoryNode))
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
                        Self.childCategoryInterface_CategoryRequestHelper.log()
                        Self.logUtil_t.putF("Loaded Child Category", Self, "getXmlData()")
                    End If
                Else
                    Self.childCategoryInterface_CategoryRequestHelper = Self.categoryInterface_CategoryRequestHelper_t
                End If
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "getXmlData()", e)
            End If
        End Try
    End Method
    

    Method setCategoryLoader(requestNode:Node)
        Local storeNameNode:Node = DomSearchHelper_S.getNode(StoreFrontData_S.getInstance().NAME, requestNode.getChildNodes())
        If storeNameNode <> Null Then
            Local storeName:String = DomNodeHelper_S.getTextNodeValue(storeNameNode)
            If storeName <> Null Then
                Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(storeName)
                Self.transformInfoInterface_CategoryRequestHelper_t = jcast_CategoryRequestHelper_transforminfointerface(New TransformInfoBasic.jinit_TransformInfoBasic(storeFrontInterface_l, Self.hashMap_CategoryRequestHelper_t, Self.pageContext_CategoryRequestHelper_t))
                If Self.transformInfoInterface_CategoryRequestHelper_t = Null Then
                    Throw New Exception.jinit_Exception("TransformInfo null")
                End If
                Local storeCategoryFactory_l:StoreCategoryFactory = New StoreCategoryFactory.jinit_StoreCategoryFactory(Self.transformInfoInterface_CategoryRequestHelper_t)
                Self.categoryLoaderInterface_CategoryRequestHelper_t = CategoryLoaderFactory_S.getInstance(storeCategoryFactory_l)
            Else
                Throw New Exception.jinit_Exception("Store Name Error: " + storeName)
            End If
        End If
    End Method
    

    Method insert:String()
        Try
            Local success:String = "Successfully Added the following to the Category table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF("inserting", Self, "insert()")
            End If
            Self.categoryLoaderInterface_CategoryRequestHelper_t.insert(Self.categoryInterface_CategoryRequestHelper_t, Self.childCategoryInterface_CategoryRequestHelper)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "insert()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to add item to Category"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "insert()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method delete_:String()
        Try
            Local success:String = (("Successfully Removed " + CategoryData_S.getInstance().NAME) + "=") + JR.str(Self.childCategoryInterface_CategoryRequestHelper.getPath())
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF("Deleting", Self, "delete()")
            End If
            Self.categoryLoaderInterface_CategoryRequestHelper_t.delete_(Self.categoryInterface_CategoryRequestHelper_t, Self.childCategoryInterface_CategoryRequestHelper)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "delete()")
            End If
            Return success
        Catch e:Exception
            Try
                Local error:String = "Failed to remove category: " + JR.str(Self.childCategoryInterface_CategoryRequestHelper.getPath())
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                    Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "delete()", e)
                End If
                Return error
            Catch e2:Exception
                Local error:String = "Failed to remove category and show the path of the failed category"
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                    Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "delete()", e2)
                End If
                Return error
            End Try
        End Try
        Return ""
    End Method
    

    Method viewCategory:String()
        Try
            Local document_l:Document = New CategoryComponent.jinit_CategoryComponent(Self.childCategoryInterface_CategoryRequestHelper).toXmlDoc()
            Local xmlString:String = XmlDocumentHelper_S.toString(document_l)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(xmlString, Self, "viewCategory()")
            End If
            Return xmlString
        Catch e:Exception
            Local error:String = "Failed to get Category"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "viewCategory()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method viewCategories:String()
        Try
            Local success:String = StringUtil_S.getInstance().EMPTY_STRING
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "viewCategories()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to view Categories table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "viewCategories()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method update:String()
        Try
            Local success:String = "New Item Successfully added"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "update()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to add Item"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "update()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type CategoryRequestHelper_S
    Global jinst:CategoryRequestHelper_S
    Field categoryRequest:String

    Function jc:CategoryRequestHelper_S()
        If jinst = Null Then
            jinst = New CategoryRequestHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.categoryRequest = New StringMaker.jinit_StringMaker().append("<").append(CategoryData_S.getInstance().REQUEST).append(">").toString()
    End Method
End Type

Function jcast_CategoryRequestHelper_categoryinterface:CategoryInterface(o:Object)
    Return CategoryInterface(o)
End Function

Function jcast_CategoryRequestHelper_transforminfointerface:TransformInfoInterface(o:Object)
    Return TransformInfoInterface(o)
End Function

