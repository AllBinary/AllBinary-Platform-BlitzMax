' Generated Code Do Not Modify
' package views.admin.inventory.listings
' juses ProductListingInterface LogUtil Directory BasicItemData StoreFrontsEntity StaticPagesEntity InventoryEntity SearchRequest InventoryColumnUtil BasicArrayList AbPathData UniqueTokens HashSet StoreFrontInterface Exception LogConfigTypes LogConfigTypeFactory AbFile DataOutputStreamFactory AbDataOutputStream StreamUtil StringMaker SpecialCharacterUtil HashMap CommonSeps StringUtil Replace SearchParams CommonPhoneStrings ServiceClientInformationInterfaceFactory AbeClientInformationInterface InventorySearchUtil JInteger InputOutputTypeData AbPath Set BasicArrayListD URLGLOBALS StdUtil GLOBALS2

Type ProductListing Extends JObject Implements ProductListingInterface
    Field logUtil_t:LogUtil
    Field directory_ProductListing_t:Directory
    Field basicItemData_t:BasicItemData
    Field storeFronts_ProductListing:StoreFrontsEntity
    Field staticPages_ProductListing:StaticPagesEntity
    Field inventory_ProductListing_u0:InventoryEntity
    Field searchRequest_ProductListing_t:SearchRequest
    Field INVENTORY_ProductListing_u9:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ProductListing()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.directory_ProductListing_t = Directory_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
        Self.INVENTORY_ProductListing_u9 = ".InventoryView"
    End Method
    

    Method jinit_ProductListing:ProductListing(searchRequest_l:SearchRequest)
        Self.jfields_ProductListing()
        Self.searchRequest_ProductListing_t = searchRequest_l
        Self.storeFronts_ProductListing = New StoreFrontsEntity.jinit_StoreFrontsEntity()
        Self.staticPages_ProductListing = New StaticPagesEntity.jinit_StaticPagesEntity()
        Self.inventory_ProductListing_u0 = New InventoryEntity.jinit_InventoryEntity()
        Return Self
    End Method
    

    Method getHashSet:HashSet(storeFront:StoreFrontInterface)
        Local inventoryColumnUtil_l:InventoryColumnUtil = InventoryColumnUtil_S.getInstance()
        Local keywords:BasicArrayList = inventoryColumnUtil_l.getColumnWhereLike(Self.inventory_ProductListing_u0, storeFront.getCategoryPath(), Self.basicItemData_t.KEYWORDS)
        Local subStoreVector:BasicArrayList = storeFront.getSubStores()
        Local size:Int = subStoreVector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local subStore:String = String(subStoreVector.get(index))
            Local substoreKeywords:BasicArrayList = inventoryColumnUtil_l.getColumnWhereLike(Self.inventory_ProductListing_u0, AbPathData_S.getInstance().SEPARATOR + subStore, Self.basicItemData_t.CATEGORY)
            keywords.addAllList(substoreKeywords)
                index :+ 1
            Wend
        End If
        Local uniqueTokens_l:UniqueTokens = New UniqueTokens.jinit_UniqueTokens()
        Local keywordHashSet:HashSet = uniqueTokens_l.getWhithoutDashesAndSkipNumberOnlyTokens(keywords)
        Return keywordHashSet
    End Method
    

    Method savePage(file:String, data:String)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().STATICPAGEGENERATIONLOGGING) Then
            Self.logUtil_t.putF("Creating File: " + file, Self, "generateAll()")
        End If
        Local newFile:AbFile = AbFile_S.createAbFile(file)
        If newFile.exists() Then
            newFile.delete_()
        End If
        newFile.createNewFile()
        If newFile.exists() Then
            Local idOutData:AbDataOutputStream = DataOutputStreamFactory_S.getInstance().getInstanceForAbFile(newFile)
            idOutData.writeBytes(data)
            idOutData.flush()
            StreamUtil_S.getInstance().close(idOutData)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().STATICPAGEGENERATIONLOGGING) Then
                Self.logUtil_t.putF("Wrote Total Bytes: " + String(newFile.length()), Self, "generateAll()")
            End If
        Else
            Throw New Exception.jinit_Exception("Could Not Create: " + file)
        End If
    End Method
    

    Method create(keywordData:String, keywordFilenameHashMap:HashMap, vector:BasicArrayList, staticPath:AbPath)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local hashMap_l:HashMap = SpecialCharacterUtil_S.getHashMap()
        hashMap_l.put(CommonSeps_S.getInstance().SPACE, StringUtil_S.getInstance().EMPTY_STRING)
        Local pageName:String = New Replace.jinit_Replace(hashMap_l).all(keywordData)
        Local searchParams_l:SearchParams = Self.searchRequest_ProductListing_t.getParams()
        searchParams_l.add(Self.basicItemData_t.KEYWORDS, keywordData)
        searchParams_l.setStartPage(CommonPhoneStrings_S.getInstance().ZERO)
        Self.searchRequest_ProductListing_t.setParams(searchParams_l)
        Self.searchRequest_ProductListing_t.setFileBaseName(pageName)
        Local abeClientInformation:AbeClientInformationInterface = ServiceClientInformationInterfaceFactory_S.getInstance()
        Local inventorySearchUtil_l:InventorySearchUtil = InventorySearchUtil_S.getInstance()
        Local productListingPages:String[] = inventorySearchUtil_l.search(abeClientInformation, Self.searchRequest_ProductListing_t, vector)
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < productListingPages.Length
            If productListingPages[index] = Null Then
                Exit jl2
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().STATICPAGEGENERATIONLOGGING) Then
                Self.logUtil_t.putF("Saving Listing: " + String(index), Self, "generateAll()")
            End If
            Local indexStr:String = StringUtil_S.getInstance().EMPTY_STRING
            If index > 0 Then
                indexStr = New JInteger.jinit_JInteger(index).toString()
            End If
            keywordFilenameHashMap.put(keywordData, pageName + indexStr)
            stringBuffer.delete_(0, stringBuffer.length())
            stringBuffer.append(staticPath.toString())
            stringBuffer.append(pageName)
            stringBuffer.append(indexStr)
            stringBuffer.append(AbPathData_S.getInstance().EXTENSION_SEP)
            stringBuffer.append(InputOutputTypeData_S.getInstance().DEFAULT_)
            Local file:String = stringBuffer.toString()
            If (Not Self.directory_ProductListing_t.create(staticPath)) Then
                Throw New Exception.jinit_Exception("Could Not Create Directory: " + JR.str(staticPath))
            End If
            Self.savePage(file, productListingPages[index])
                index :+ 1
            Wend
        End If
    End Method
    

    Method addStaticPageInfoToDatabase(storeFront:StoreFrontInterface, keywordFilenameHashMap:HashMap)
        Local keywordHashSet:Set = keywordFilenameHashMap.keySet()
        Local keywordArray:Object[] = keywordHashSet.toArray()
        Local size:Int = keywordArray.Length
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            Local insertVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local keywordData:String = String(keywordArray[index])
            Local fileName:String = String(keywordFilenameHashMap.get(keywordData))
            insertVector.add(storeFront.getName())
            insertVector.add(keywordData)
            insertVector.add(fileName)
            Self.staticPages_ProductListing.insert(insertVector)
                index :+ 1
            Wend
        End If
    End Method
    

    Method generateAll:String()
        Try
            Local storeFront:StoreFrontInterface = Self.searchRequest_ProductListing_t.getStoreFront()
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(URLGLOBALS_S.getWebappPath())
            stringBuffer.append(storeFront.getName())
            stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
            stringBuffer.append(storeFront.getStaticPath())
            Local staticPath:AbPath = New AbPath.jinit_AbPath(stringBuffer.toString(), StringUtil_S.getInstance().EMPTY_STRING)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().STATICPAGEGENERATIONLOGGING) Then
                Self.logUtil_t.putF("Store Static Pages Path: " + JR.str(staticPath), Self, "generateAll()")
            End If
            Local keywordHashSet:HashSet = Self.getHashSet(storeFront)
            Local keywordArray:Object[] = keywordHashSet.toArray()
            Local size:Int = keywordArray.Length
            Local keywordFilenameHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
            If size = 0 Then
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append("Products For ")
                stringBuffer.append(storeFront.getName())
                stringBuffer.append(" Store Not Found")
                Return stringBuffer.toString()
            End If
            Local inventorySearchUtil_l:InventorySearchUtil = InventorySearchUtil_S.getInstance()
            Local vector:BasicArrayList = inventorySearchUtil_l.getBasicItemIdColumn(Self.searchRequest_ProductListing_t)
            If 1 Then
                Local index:Int = 0
                #jl4
                While index < size
                Local keywordData:String = String(keywordArray[index])
                If (keywordData).Length > 1 Then
                    Self.create(keywordData, keywordFilenameHashMap, vector, staticPath)
                End If
                    index :+ 1
                Wend
            End If
            Self.addStaticPageInfoToDatabase(storeFront, keywordFilenameHashMap)
            stringBuffer.delete_(0, stringBuffer.length())
            stringBuffer.append("Static Files Generated Successfully For ")
            stringBuffer.append(storeFront.getName())
            stringBuffer.append(" it used packages ")
            stringBuffer.append(storeFront.getPackageLocation())
            stringBuffer.append(Self.INVENTORY_ProductListing_u9)
            Return stringBuffer.toString()
        Catch e:Exception
            Throw e
        End Try
        Return ""
    End Method
    

    Method generateAll:String(storeName:String)
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            If storeName <> Null Then
                If (storeName).Compare(GLOBALS2_S.jc().GENERATEALLSTORES) <> 0 Then
                    Self.searchRequest_ProductListing_t.setStoreFront(Self.storeFronts_ProductListing.getStoreFrontInterface(storeName))
                    stringBuffer.append(Self.generateAll())
                    stringBuffer.append("<br />")
                Else
                    Local storeFrontVector:BasicArrayList = Self.storeFronts_ProductListing.getStoreFrontNames()
                    Local size:Int = storeFrontVector.size()
                    If 1 Then
                        Local index:Int = 0
                        #jl5
                        While index < size
                        storeName = String(storeFrontVector.get(index))
                        Self.searchRequest_ProductListing_t.setStoreFront(Self.storeFronts_ProductListing.getStoreFrontInterface(storeName))
                        stringBuffer.append(Self.generateAll())
                        stringBuffer.append("<br />")
                            index :+ 1
                        Wend
                    End If
                End If
            Else
                Return "Generation Failed No Store Specified<br/>"
            End If
            stringBuffer.append("All Static Pages Generated<br/>")
            Return stringBuffer.toString()
        Catch e:Exception
            Throw e
        End Try
        Return ""
    End Method
End Type

Type ProductListing_S
    Global jinst:ProductListing_S

    Function jc:ProductListing_S()
        If jinst = Null Then
            jinst = New ProductListing_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

