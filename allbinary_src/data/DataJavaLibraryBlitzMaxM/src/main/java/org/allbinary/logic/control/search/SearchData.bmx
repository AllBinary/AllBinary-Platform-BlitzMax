' Generated Code Do Not Modify
' package org.allbinary.logic.control.search
' juses

Type SearchData Extends JObject
    

    Method jinit_SearchData:SearchData()
        Return Self
    End Method
End Type

Type SearchData_S
    Global jinst:SearchData_S
    Field TOTAL_NUMBER_PAGES:String
    Field TOTAL_NUMBER_ITEMS_ON_THIS_PAGE:String
    Field TOTAL_NUMBER_ITEMS:String
    Field DEFAULT_PAGE_LENGTH:Int
    Field GENERATESTATICPAGES:String
    Field SEARCHBYSUMMARY:String
    Field SEARCHBYDESCRIPTION:String
    Field SEARCHBYCATEGORY:String
    Field SEARCHCATEGORIES:String
    Field FILENAME:String
    Field COLUMNNAME:String
    Field COLUMNVALUE:String
    Field PARAMS:String
    Field LENGTH:String
    Field ORDER:String
    Field PAGE:String
    Field FIELDS:String
    Field FIELD_:String
    Field SORTBY:String
    Field TYPE_:String
    Field PAGE_INFO:String
    Field SEARCH:String
    Field MAKEPUBLIC:String

    Function jc:SearchData_S()
        If jinst = Null Then
            jinst = New SearchData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.TOTAL_NUMBER_PAGES = "SEARCHDATA_TOTALNUMBEROFPAGES"
        Self.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE = "SEARCHDATA_TOTALNUMBEROFITEMSONTHISPAGE"
        Self.TOTAL_NUMBER_ITEMS = "SEARCHDATA_TOTALNUMBEROFITEMS"
        Self.DEFAULT_PAGE_LENGTH = 10
        Self.GENERATESTATICPAGES = "Generate Static Pages"
        Self.SEARCHBYSUMMARY = "Search By Summary"
        Self.SEARCHBYDESCRIPTION = "Search By Description"
        Self.SEARCHBYCATEGORY = "Search By Category"
        Self.SEARCHCATEGORIES = "Search Categories"
        Self.FILENAME = "SEARCHDATA_BASEFILENAME"
        Self.COLUMNNAME = "COLUMN_NAME"
        Self.COLUMNVALUE = "COLUMN_VALUE"
        Self.PARAMS = "SEARCHDATA_PARAMS"
        Self.LENGTH = "SEARCHDATA_LENGTH"
        Self.ORDER = "SEARCHDATA_ORDER"
        Self.PAGE = "SEARCHDATA_PAGE"
        Self.FIELDS = "SEARCHDATA_FIELDS"
        Self.FIELD_ = "SEARCHDATA_FIELD"
        Self.SORTBY = "SEARCHDATA_SORTBY"
        Self.TYPE_ = "SEARCHDATA_TYPE"
        Self.PAGE_INFO = "pageInfo"
        Self.SEARCH = "search"
        Self.MAKEPUBLIC = "Make Public"
    End Method
End Type

