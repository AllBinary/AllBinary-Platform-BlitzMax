' Generated Code Do Not Modify
' package views.generic.inventory
' juses LogUtil CommonStrings CommonPhoneStrings BasicItemData InventoryEntityFactory InventoryEntity StoreFrontInterface InventoryColumnUtil BasicArrayList LogConfigTypes LogConfigTypeFactory SearchRequest Exception ModDomHelper SearchData XmlDocumentHelper TransformDocumentInterface Node SearchParams HashMap Replace CommonSeps StringValidationUtil StringMaker Document TransformStoreDocumentFactory InventoryData JInteger ItemInterface BasicItemView BasicArrayListD BasketData StoreTransformer TransformInfoHttpSearch TransformInfoInterface AbeClientInformationInterface

Type InventorySearchUtil Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_InventorySearchUtil_t:CommonStrings
    Field commonPhoneStrings_InventorySearchUtil_t:CommonPhoneStrings
    Field basicItemData_t:BasicItemData

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InventorySearchUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_InventorySearchUtil_t = CommonStrings_S.getInstance()
        Self.commonPhoneStrings_InventorySearchUtil_t = CommonPhoneStrings_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
    End Method

    Method jinit_InventorySearchUtil:InventorySearchUtil()
        Self.jfields_InventorySearchUtil()
        Return Self
    End Method
    

    Method getBasicItemIdColumn:BasicArrayList(searchRequest_l:SearchRequest)
        Local inventoryEntityInterface:InventoryEntity = InventoryEntityFactory_S.getInstance().getInventoryEntityInstance()
        Local storeFrontInterface_l:StoreFrontInterface = searchRequest_l.getStoreFront()
        Local inventorySearchUtil_l:InventoryColumnUtil = InventoryColumnUtil_S.getInstance()
        Local column:BasicArrayList = inventorySearchUtil_l.getColumnWhereLike(inventoryEntityInterface, storeFrontInterface_l.getCategoryPath(), Self.basicItemData_t.ID)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRODUCTSEARCHLOGGING) Then
            Self.logUtil_t.putF("Number Of Items Found: " + String(column.size()), Self, "search")
        End If
        Local subStoreVector:BasicArrayList = storeFrontInterface_l.getSubStores()
        Local size:Int = subStoreVector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local subStore:String = String(subStoreVector.get(index))
            Local substoreIdColumn:BasicArrayList = inventorySearchUtil_l.getColumnWhereLike(inventoryEntityInterface, subStore, Self.basicItemData_t.ID)
            column.addAllList(substoreIdColumn)
                index :+ 1
            Wend
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRODUCTSEARCHLOGGING) Then
            Self.logUtil_t.putF("Number Of Items Found Including SubStores: " + String(column.size()), Self, "search")
        End If
        Return column
    End Method
    

    Method getNoResults:String(viewDocumentInterface:TransformDocumentInterface, inventoryNode:Node)
        inventoryNode.appendChild(ModDomHelper_S.createNameValueNodes(viewDocumentInterface.getDoc(), SearchData_S.jc().TOTAL_NUMBER_PAGES, Self.commonPhoneStrings_InventorySearchUtil_t.ZERO))
        inventoryNode.appendChild(ModDomHelper_S.createNameValueNodes(viewDocumentInterface.getDoc(), SearchData_S.jc().TOTAL_NUMBER_ITEMS, Self.commonPhoneStrings_InventorySearchUtil_t.ZERO))
        Local success:String = XmlDocumentHelper_S.toString(viewDocumentInterface.getDoc())
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRODUCTSEARCHLOGGING) Then
            Self.logUtil_t.putF("No Results Xml: " + success, Self, "search")
        End If
        Return success
    End Method
    

    Method search:String[](abeClientInformation:AbeClientInformationInterface, searchRequest_l:SearchRequest, column:BasicArrayList)
        Try
            Local inventoryEntityInterface:InventoryEntity = InventoryEntityFactory_S.getInstance().getInventoryEntityInstance()
            Local searchParams_l:SearchParams = searchRequest_l.getParams()
            Local startPage:Int = searchParams_l.getStartPageInt().intValue()
            Local endPage:Int = searchParams_l.getEndPageInt().intValue()
            Local pageLength:Int = searchParams_l.getLengthInt().intValue()
            Local savedPagesInRange:Int = 0
            Local columnValueHashMap:HashMap = searchParams_l.get()
            Local keyword:String = New Replace.jinit_Replace("-", CommonSeps_S.getInstance().SPACE).all(String(columnValueHashMap.get(Self.basicItemData_t.KEYWORDS)))
            If StringValidationUtil_S.getInstance().isEmpty(keyword) Then
                Return Null
            End If
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            If startPage >= 0 Then
                If pageLength = 0 Then
                    pageLength = SearchData_S.jc().DEFAULT_PAGE_LENGTH
                End If
                Local MAXPAGES:Int = 100
                Local productListingPages:String[] = New String[MAXPAGES]
                Local documents:Document[] = New Document[MAXPAGES]
                Local inventoryNodes:Node[] = New Node[MAXPAGES]
                keyword = (keyword).ToUpper()
                Local lastPage:Int = -1
                Local numberOfResultsOnCurrentPage:Int = 0
                Local numberOfResults:Int = 0
                Local viewDocumentInterface:TransformDocumentInterface = TransformStoreDocumentFactory_S.getInstance(searchRequest_l)
                Local inventoryNode:Node = viewDocumentInterface.getDoc().createElement(InventoryData_S.jc().INVENTORY)
                viewDocumentInterface.getBaseNode().appendChild(inventoryNode)
                inventoryNode.appendChild(ModDomHelper_S.createNameValueNodes(viewDocumentInterface.getDoc(), SearchData_S.jc().PAGE, New JInteger.jinit_JInteger(startPage).toString()))
                If searchRequest_l.getFileBaseName() <> Null Then
                    inventoryNode.appendChild(searchRequest_l.getFileBaseNameNode(viewDocumentInterface.getDoc()))
                End If
                Local currentPage:Int = -1
                Local size:Int = column.size()
                If 1 Then
                    Local index:Int = 0
                    #jl2
                    While index < size
                    Local product:String = JR.newString(String(column.get(index)))
                    Local itemInterface_l:ItemInterface = inventoryEntityInterface.getItem(product)
                    Local keywords:String = itemInterface_l.getKeywords()
                    keywords = (keywords).ToUpper()
                    If JR.indexOf(keywords, keyword) <> -1 Then
                        If ((currentPage + 1) >= startPage) And ((currentPage + 1) <= endPage) Then
                            Local itemNode:Node = New BasicItemView.jinit_BasicItemView(itemInterface_l, New BasicArrayListD.jinit_BasicArrayListD()).toXmlNode(viewDocumentInterface.getDoc())
                            itemNode.appendChild(ModDomHelper_S.createNameValueNodes(viewDocumentInterface.getDoc(), BasketData_S.jc().ITEMTOTALINBASKET, Self.commonPhoneStrings_InventorySearchUtil_t.ONE))
                            inventoryNode.appendChild(itemNode.cloneNode(True))
                        End If
                        currentPage = ((numberOfResults + 1) / pageLength) - 1
                        numberOfResultsOnCurrentPage :+ 1
                        If lastPage < currentPage Then
                            If (currentPage >= startPage) And (currentPage <= endPage) Then
                                inventoryNode.appendChild(ModDomHelper_S.createNameValueNodes(viewDocumentInterface.getDoc(), SearchData_S.jc().TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, New JInteger.jinit_JInteger(numberOfResultsOnCurrentPage).toString()))
                                documents[currentPage] = viewDocumentInterface.getDoc()
                                inventoryNodes[currentPage] = inventoryNode
                                savedPagesInRange :+ 1
                                viewDocumentInterface = TransformStoreDocumentFactory_S.getInstance(searchRequest_l)
                                inventoryNode = viewDocumentInterface.getDoc().createElement(InventoryData_S.jc().INVENTORY)
                                viewDocumentInterface.getBaseNode().appendChild(inventoryNode)
                                inventoryNode.appendChild(ModDomHelper_S.createNameValueNodes(viewDocumentInterface.getDoc(), SearchData_S.jc().PAGE, New JInteger.jinit_JInteger(currentPage + 1).toString()))
                                If searchRequest_l.getFileBaseName() <> Null Then
                                    inventoryNode.appendChild(searchRequest_l.getFileBaseNameNode(viewDocumentInterface.getDoc()))
                                End If
                            End If
                            lastPage = currentPage
                            numberOfResultsOnCurrentPage = 0
                        End If
                        numberOfResults :+ 1
                        If lastPage >= (MAXPAGES - 1) Then
                            Exit jl2
                        End If
                    End If
                        index :+ 1
                    Wend
                End If
                If (numberOfResultsOnCurrentPage > 0) And (((currentPage + 1) >= startPage) And ((currentPage + 1) <= endPage)) Then
                    inventoryNode.appendChild(ModDomHelper_S.createNameValueNodes(viewDocumentInterface.getDoc(), SearchData_S.jc().TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, New JInteger.jinit_JInteger(numberOfResultsOnCurrentPage - 1).toString()))
                    documents[lastPage + 1] = viewDocumentInterface.getDoc()
                    inventoryNodes[lastPage + 1] = inventoryNode
                    savedPagesInRange :+ 1
                End If
                If numberOfResultsOnCurrentPage > 0 Then
                    lastPage :+ 1
                End If
                If endPage > (MAXPAGES - 1) Then
                    endPage = MAXPAGES - 1
                End If
                If 1 Then
                    Local index:Int = startPage
                    #jl3
                    While index <= endPage
                    If index <= lastPage Then
                        Local tempDocument:Document = documents[index]
                        inventoryNodes[index].appendChild(ModDomHelper_S.createNameValueNodes(tempDocument, SearchData_S.jc().TOTAL_NUMBER_PAGES, New JInteger.jinit_JInteger(lastPage + 1).toString()))
                        inventoryNodes[index].appendChild(ModDomHelper_S.createNameValueNodes(tempDocument, SearchData_S.jc().TOTAL_NUMBER_ITEMS, New JInteger.jinit_JInteger(numberOfResults).toString()))
                        If 1 Then
                            Local pageIndex:Int = 0
                            #jl4
                            While pageIndex <= lastPage
                            stringBuffer.delete_(0, stringBuffer.length())
                            stringBuffer.append(searchRequest_l.getFileBaseName())
                            If stringBuffer.length() > 0 Then
                                If pageIndex <> 0 Then
                                    stringBuffer.append(JInteger_S.toString(pageIndex))
                                End If
                                inventoryNodes[index].appendChild(ModDomHelper_S.createNameValueNodes(tempDocument, SearchData_S.jc().PAGE_INFO, JInteger_S.toString(pageIndex), stringBuffer.toString()))
                            Else
                                inventoryNodes[index].appendChild(ModDomHelper_S.createNameValueNodes(tempDocument, SearchData_S.jc().PAGE_INFO, JInteger_S.toString(pageIndex), SearchData_S.jc().SEARCH))
                            End If
                                pageIndex :+ 1
                            Wend
                        End If
                        Local success:String = XmlDocumentHelper_S.toString(tempDocument)
                        productListingPages[index] = New StoreTransformer.jinit_StoreTransformer(abeClientInformation, TransformInfoInterface(New TransformInfoHttpSearch.jinit_TransformInfoHttpSearch(searchRequest_l))).translate(success)
                    End If
                        index :+ 1
                    Wend
                End If
                If savedPagesInRange = 0 Then
                    Local result:String = Self.getNoResults(viewDocumentInterface, inventoryNode)
                    productListingPages[0] = New StoreTransformer.jinit_StoreTransformer(abeClientInformation, New TransformInfoHttpSearch.jinit_TransformInfoHttpSearch(searchRequest_l)).translate(result)
                End If
                Return productListingPages
            Else
                Return Null
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRODUCTSEARCHLOGGINGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_InventorySearchUtil_t.FAILURE, Self, "search", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type InventorySearchUtil_S
    Global jinst:InventorySearchUtil_S
    Field instance:InventorySearchUtil

    Function jc:InventorySearchUtil_S()
        If jinst = Null Then
            jinst = New InventorySearchUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New InventorySearchUtil.jinit_InventorySearchUtil()
    End Method
    

    Function getInstance:InventorySearchUtil()
        Return InventorySearchUtil_S.jc().instance
    End Function
End Type

