' Generated Code Do Not Modify
' package views.generic.inventory
' juses InventoryViewSearchInterface LogUtil CommonStrings BasicItemData SearchRequest StoreFrontInterface SearchParams HashMap StaticPagesEntity Replace CommonSeps StringValidationUtil StringMaker AbPathData InputOutputTypeData LogConfigTypes LogConfigTypeFactory Exception ServiceClientInformationInterfaceFactory AbeClientInformationInterface InventorySearchUtil BasicArrayList InventorySearchProductUtil

Type InventorySearch Extends JObject Implements InventoryViewSearchInterface
    Field logUtil_t:LogUtil
    Field commonStrings_InventorySearch_t:CommonStrings
    Field basicItemData_t:BasicItemData
    Field searchRequest_InventorySearch_t:SearchRequest

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InventorySearch()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_InventorySearch_t = CommonStrings_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
    End Method
    

    Method jinit_InventorySearch:InventorySearch(searchRequest_l:SearchRequest)
        
        Self.jfields_InventorySearch()
        Self.searchRequest_InventorySearch_t = searchRequest_l
        Return Self
    End Method
    

    Method searchSingleStaticPage:String()
        Try
            Local storeFront:StoreFrontInterface = Self.searchRequest_InventorySearch_t.getStoreFront()
            Local searchParams_l:SearchParams = Self.searchRequest_InventorySearch_t.getParams()
            Local columnValueHashMap:HashMap = searchParams_l.get()
            Local file:String = New StaticPagesEntity.jinit_StaticPagesEntity().getFile(storeFront.getName(), New Replace.jinit_Replace("-", CommonSeps_S.getInstance().SPACE).all(String(columnValueHashMap.get(Self.basicItemData_t.KEYWORDS))))
            If StringValidationUtil_S.getInstance().isEmpty(file) Then
                Return ""
            Else
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append(storeFront.getCurrentHostName())
                stringBuffer.append(storeFront.getCurrentHostNamePath())
                stringBuffer.append(storeFront.getStaticPath())
                stringBuffer.append(file)
                stringBuffer.append(Self.searchRequest_InventorySearch_t.getParams().getEndPage())
                stringBuffer.append(AbPathData_S.getInstance().EXTENSION_SEP)
                stringBuffer.append(InputOutputTypeData_S.getInstance().DEFAULT_)
                Local filePath:String = New Replace.jinit_Replace(CommonSeps_S.getInstance().SPACE, "%20").all(stringBuffer.toString())
                Return filePath
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRODUCTSEARCHLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_InventorySearch_t.FAILURE, Self, "searchSingleStaticPage", e)
            End If
            Throw New Exception.jinit_Exception("Failed retrieve Single Product Page Static")
        End Try
        Return ""
    End Method
    

    Method searchSingleDynamicPage:String()
        Try
            Local str:String[] = Self.search()
            Return str[Self.searchRequest_InventorySearch_t.getParams().getStartPageInt().intValue()]
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRODUCTSEARCHLOGGINGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_InventorySearch_t.FAILURE, Self, "searchSingleDynamicPage", e)
            End If
            Throw New Exception.jinit_Exception("Failed retrieve Single Product Page Dynamically")
        End Try
        Return ""
    End Method
    

    Method search:String[]()
        Local abeClientInformation:AbeClientInformationInterface = ServiceClientInformationInterfaceFactory_S.getInstance()
        Local inventorySearchUtil_l:InventorySearchUtil = InventorySearchUtil_S.getInstance()
        Local vector:BasicArrayList = inventorySearchUtil_l.getBasicItemIdColumn(Self.searchRequest_InventorySearch_t)
        Return inventorySearchUtil_l.search(abeClientInformation, Self.searchRequest_InventorySearch_t, vector)
    End Method
    

    Method getProduct:String(product:String)
        Local abeClientInformation:AbeClientInformationInterface = ServiceClientInformationInterfaceFactory_S.getInstance()
        Return InventorySearchProductUtil_S.getInstance().getProduct(abeClientInformation, Self.searchRequest_InventorySearch_t, product)
    End Method
End Type

Type InventorySearch_S
    Global jinst:InventorySearch_S

    Function jc:InventorySearch_S()
        If jinst = Null Then
            jinst = New InventorySearch_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

