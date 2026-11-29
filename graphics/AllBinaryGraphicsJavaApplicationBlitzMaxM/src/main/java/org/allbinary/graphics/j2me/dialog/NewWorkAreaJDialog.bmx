' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.dialog
' juses JDialog MyFrame Dimension JTextField Frame JButton ActionListener Exception ActionEvent GridLayout JLabel JInteger GraphicsException WorkAreaJPanel WorkAreaJPanelInterface WindowAdapter WindowEvent

Type NewWorkAreaJDialog Extends JDialog
    Field parent_NewWorkAreaJDialog:MyFrame
    Field dimension_NewWorkAreaJDialog_t:Dimension
    Field xSizeJTextField_NewWorkAreaJDialog:JTextField
    Field ySizeJTextField_NewWorkAreaJDialog:JTextField
    Field nameJTextField_NewWorkAreaJDialog:JTextField
    

    Method jinit_NewWorkAreaJDialog:NewWorkAreaJDialog(parent:MyFrame, modal:Int, dimension_l:Dimension, newName:String)
        Self.jinit_JDialog(Frame(parent), modal)
        Try
            Self.initComponents()
            Self.parent_NewWorkAreaJDialog = parent
            Self.xSizeJTextField_NewWorkAreaJDialog = New JTextField.jinit_JTextField("12")
            Self.ySizeJTextField_NewWorkAreaJDialog = New JTextField.jinit_JTextField("12")
            Self.nameJTextField_NewWorkAreaJDialog = New JTextField.jinit_JTextField(newName)
            Self.dimension_NewWorkAreaJDialog_t = dimension_l
            Local submitButton:JButton = New JButton.jinit_JButton("Ok")
            submitButton.addActionListener(New NewWorkAreaJDialog_j1.jinit_NewWorkAreaJDialog_j1(Self))
            Self.setSize(150, 100)
            Self.getContentPane().setLayout(New GridLayout.jinit_GridLayout(5, 2))
            Self.getContentPane().add(New JLabel.jinit_JLabel("Please enter"))
            Self.getContentPane().add(New JLabel.jinit_JLabel(" the size."))
            Self.getContentPane().add(New JLabel.jinit_JLabel("Name:"))
            Self.getContentPane().add(Self.nameJTextField_NewWorkAreaJDialog)
            Self.getContentPane().add(New JLabel.jinit_JLabel("X: "))
            Self.getContentPane().add(Self.xSizeJTextField_NewWorkAreaJDialog)
            Self.getContentPane().add(New JLabel.jinit_JLabel("Y: "))
            Self.getContentPane().add(Self.ySizeJTextField_NewWorkAreaJDialog)
            Self.getContentPane().add(submitButton)
            Self.show()
        Catch e:Exception
            Throw e
        End Try
        Return Self
    End Method
    

    Method disposeNewDialog()
        Try
            Local canvasWidth:JInteger = New JInteger.jinit_JInteger(Self.xSizeJTextField_NewWorkAreaJDialog.getText())
            Local canvasHeight:JInteger = New JInteger.jinit_JInteger(Self.ySizeJTextField_NewWorkAreaJDialog.getText())
            Local newName:String = Self.nameJTextField_NewWorkAreaJDialog.getText()
            If newName = Null Then
                Throw New GraphicsException.jinit_GraphicsException("No Name", Self, "disposeNewDialog")
            End If
            Local workAreaJPanel_l:WorkAreaJPanel = New WorkAreaJPanel.jinit_WorkAreaJPanel(newName, Self.dimension_NewWorkAreaJDialog_t, canvasWidth.intValue(), canvasHeight.intValue())
            workAreaJPanel_l.setLayout(New GridLayout.jinit_GridLayout(1, 1))
            Self.parent_NewWorkAreaJDialog.add(WorkAreaJPanelInterface(workAreaJPanel_l))
            Self.dispose()
        Catch e:Exception
            Throw e
        End Try
    End Method
    

    Method initComponents()
        Self.addWindowListener(New NewWorkAreaJDialog_j2.jinit_NewWorkAreaJDialog_j2(Self))
        Self.pack()
    End Method
    

    Method closeDialog(evt:WindowEvent)
        Self.setVisible(False)
        Self.dispose()
    End Method
End Type

Type NewWorkAreaJDialog_S
    Global jinst:NewWorkAreaJDialog_S

    Function jc:NewWorkAreaJDialog_S()
        If jinst = Null Then
            jinst = New NewWorkAreaJDialog_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function main(args:String[])
        Try
            New NewWorkAreaJDialog.jinit_NewWorkAreaJDialog(New MyFrame.jinit_MyFrame(), True, New Dimension.jinit_Dimension(100, 100), "testing").show()
        Catch e:Exception
        End Try
    End Function
End Type

Type NewWorkAreaJDialog_j1 Extends ActionListener
    Field jouter:NewWorkAreaJDialog

    Method jinit_NewWorkAreaJDialog_j1:NewWorkAreaJDialog_j1(jouter:NewWorkAreaJDialog)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


                Method actionPerformed(evt:ActionEvent)
                    Try
                        Self.jouter.disposeNewDialog()
                    Catch e:Exception
                    End Try
                End Method
End Type

Type NewWorkAreaJDialog_j2 Extends WindowAdapter
    Field jouter:NewWorkAreaJDialog

    Method jinit_NewWorkAreaJDialog_j2:NewWorkAreaJDialog_j2(jouter:NewWorkAreaJDialog)
        Self.jouter = jouter
        Self.jinit_WindowAdapter()
        Return Self
    End Method


            Method windowClosing(evt:WindowEvent)
                Self.jouter.closeDialog(evt)
            End Method
End Type

