' Generated Code Do Not Modify
' package views.generic.address
' juses DomNodeInterface LogUtil CommonStrings StreetAddressData Node URLGLOBALS FREEBLISKET_PATH_GLOBALS LineReader ModDomHelper LogConfigTypes LogConfigTypeFactory Exception Document

Type StatesView Extends JObject Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field commonStrings_StatesView_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StatesView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_StatesView_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_StatesView:StatesView()
        Self.jfields_StatesView()
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Local node_l:Node = document_l.createElement(StreetAddressData_S.jc().STATES)
            Local statesFile:String = (URLGLOBALS_S.getMainPath() + FREEBLISKET_PATH_GLOBALS_S.getInstance().LINEDATAPATH) + "states.txt"
            Local lineReader_l:LineReader = New LineReader.jinit_LineReader(statesFile)
            #jl1
            While lineReader_l.hasNext()
                Local option:String = lineReader_l.next_()
                node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, StreetAddressData_S.jc().STATE, option))
            Wend
            Return node_l
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_StatesView_t.FAILURE, Self, "toXmlNode", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type StatesView_S
    Global jinst:StatesView_S

    Function jc:StatesView_S()
        If jinst = Null Then
            jinst = New StatesView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

