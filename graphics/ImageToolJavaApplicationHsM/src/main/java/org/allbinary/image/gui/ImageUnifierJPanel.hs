{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
--  
-- Generated Code Do Not Modify
-- package org.allbinary.image.gui
module ImageUnifierJPanel (module ImageUnifierJPanel, module JPanel) where

import JPanel hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, init, init_super, init_impl, updateImage_j0, updateImage_j0_super, updateImage_j0_impl, updateImage, updateImageWithFudgedImages, updateImageWithFudgedImages_super, updateImageWithFudgedImages_impl, updateImage_j1, updateImage_j1_super, updateImage_j1_impl, updateImage, updateOnPropertiesChange, updateOnPropertiesChange_super, updateOnPropertiesChange_impl, initComponents, initComponents_super, initComponents_impl, jButton2ActionPerformed, jButton2ActionPerformed_super, jButton2ActionPerformed_impl, columnsJTextFieldKeyPressed, columnsJTextFieldKeyPressed_super, columnsJTextFieldKeyPressed_impl, columnsJTextFieldKeyTyped, columnsJTextFieldKeyTyped_super, columnsJTextFieldKeyTyped_impl, columnsJTextFieldPropertyChange, columnsJTextFieldPropertyChange_super, columnsJTextFieldPropertyChange_impl, fudgeItJButtonActionPerformed, fudgeItJButtonActionPerformed_super, fudgeItJButtonActionPerformed_impl, cellHeightJTextFieldActionPerformed, cellHeightJTextFieldActionPerformed_super, cellHeightJTextFieldActionPerformed_impl, cellWidthJTextFieldActionPerformed, cellWidthJTextFieldActionPerformed_super, cellWidthJTextFieldActionPerformed_impl, columnsJTextFieldActionPerformed, columnsJTextFieldActionPerformed_super, columnsJTextFieldActionPerformed_impl, rowsJTextFieldActionPerformed, rowsJTextFieldActionPerformed_super, rowsJTextFieldActionPerformed_impl, jButton1ActionPerformed, jButton1ActionPerformed_super, jButton1ActionPerformed_impl, downJButtonActionPerformed, downJButtonActionPerformed_super, downJButtonActionPerformed_impl, upJButtonActionPerformed, upJButtonActionPerformed_super, upJButtonActionPerformed_impl, jButtonOrderActionPerformed, jButtonOrderActionPerformed_super, jButtonOrderActionPerformed_impl, getImageProcessorInput, getImageProcessorInput_super, getImageProcessorInput_impl, setImageProcessorInput, setImageProcessorInput_super, setImageProcessorInput_impl, logUtil, commonStrings, imageStrings, imagesRatioUtil, imageProcessorInput, icon, imageUnifierProperties, result, isImageFillIn, avgRatioJTextField, cellHeightJTextField, cellRatioJTextField, cellWidthJTextField, columnsJTextField, downJButton, fudgeItJButton, imageJList, jButton1, jButton2, jButtonOrder, jLabel1, jLabel2, jLabel3, jLabel4, jLabel5, jLabel6, jPanel1, jScrollPane1, jScrollPane2, rowsJTextField, upJButton)
import AllBinaryJava
import qualified JavaFieldOf
import Data.IORef
import Data.Bits
import Data.Char hiding (GeneralCategory (..))
import Data.Int
import Data.Word
import Data.List hiding (List)
import Data.Function (fix)
import Control.Monad
import Control.Exception
import Control.Concurrent (threadDelay)
import Numeric (showHex)
import System.IO
import System.IO.Unsafe (unsafePerformIO)
import qualified GHC.Float
import qualified ImageIconUnique -- same package or java.lang
import qualified DefaultListModel -- same package or java.lang
import qualified ImageIcon -- same package or java.lang
import qualified Icon -- same package or java.lang
import qualified BufferedImage -- java.awt.image.BufferedImage
import qualified File -- java.io.File
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified FileWrapperUtil -- org.allbinary.logic.io.file.FileWrapperUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified ImagePersistanceUtil -- org.allbinary.media.image.ImagePersistanceUtil
import qualified ImageProcessorInput -- org.allbinary.media.image.ImageProcessorInput
import qualified ImageProcessorInputCompositeInterface -- org.allbinary.media.image.ImageProcessorInputCompositeInterface
import qualified ImageStrings -- org.allbinary.media.image.ImageStrings
import qualified ImageUnifierCell -- org.allbinary.media.image.ImageUnifierCell
import qualified ImageUnifierProperties -- org.allbinary.media.image.ImageUnifierProperties
import qualified ImageUnifierUtil -- org.allbinary.media.image.ImageUnifierUtil
import qualified ImageUtil -- org.allbinary.media.image.ImageUtil
import qualified ImagesRatioUtil -- org.allbinary.media.image.ImagesRatioUtil
import qualified CommonPhoneStrings -- org.allbinary.string.CommonPhoneStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified Dimension -- java.awt.Dimension
import qualified ActionEvent -- java.awt.event.ActionEvent
import qualified ActionListener -- java.awt.event.ActionListener
import qualified KeyAdapter -- java.awt.event.KeyAdapter
import qualified KeyEvent -- java.awt.event.KeyEvent
import qualified PropertyChangeEvent -- java.beans.PropertyChangeEvent
import qualified PropertyChangeListener -- java.beans.PropertyChangeListener
import qualified GroupLayout -- javax.swing.GroupLayout
import qualified JButton -- javax.swing.JButton
import qualified JLabel -- javax.swing.JLabel
import qualified JList -- javax.swing.JList
import qualified JPanel -- javax.swing.JPanel
import qualified JScrollPane -- javax.swing.JScrollPane
import qualified JTextField -- javax.swing.JTextField
import qualified LayoutStyle -- javax.swing.LayoutStyle
-- import javax.swing.*

default (Int, Int64, Double)

-- implements ImageProcessorInputCompositeInterface
data ImageUnifierJPanel = ImageUnifierJPanel
    { header_ :: JavaHeader
    , base :: JPanel.JPanel
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , imageStrings :: IORef (ImageStrings.ImageStrings)
    , imagesRatioUtil :: IORef (ImagesRatioUtil.ImagesRatioUtil)
    , imageProcessorInput :: IORef (ImageProcessorInput.ImageProcessorInput)
    , icon :: IORef (JavaArray (ImageIconUnique.ImageIconUnique))
    , imageUnifierProperties :: IORef (ImageUnifierProperties.ImageUnifierProperties)
    , result :: IORef (BufferedImage.BufferedImage)
    , isImageFillIn :: IORef (Bool)
    , avgRatioJTextField :: IORef (JTextField.JTextField)
    , cellHeightJTextField :: IORef (JTextField.JTextField)
    , cellRatioJTextField :: IORef (JTextField.JTextField)
    , cellWidthJTextField :: IORef (JTextField.JTextField)
    , columnsJTextField :: IORef (JTextField.JTextField)
    , downJButton :: IORef (JButton.JButton)
    , fudgeItJButton :: IORef (JButton.JButton)
    , imageJList :: IORef (JList.JList)
    , jButton1 :: IORef (JButton.JButton)
    , jButton2 :: IORef (JButton.JButton)
    , jButtonOrder :: IORef (JButton.JButton)
    , jLabel1 :: IORef (JLabel.JLabel)
    , jLabel2 :: IORef (JLabel.JLabel)
    , jLabel3 :: IORef (JLabel.JLabel)
    , jLabel4 :: IORef (JLabel.JLabel)
    , jLabel5 :: IORef (JLabel.JLabel)
    , jLabel6 :: IORef (JLabel.JLabel)
    , jPanel1 :: IORef (JPanel.JPanel)
    , jScrollPane1 :: IORef (JScrollPane.JScrollPane)
    , jScrollPane2 :: IORef (JScrollPane.JScrollPane)
    , rowsJTextField :: IORef (JTextField.JTextField)
    , upJButton :: IORef (JButton.JButton)
    }

instance JavaNull ImageUnifierJPanel where
    javaNull = javaNullRecord "ImageUnifierJPanel"

instance JavaEquals ImageUnifierJPanel where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ImageUnifierJPanel where
    (==) = jrecordEquals

instance JavaObjectClass ImageUnifierJPanel where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.image.gui.ImageUnifierJPanel"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (JPanel.JPanel) a => JavaFieldOf.JFieldOf n ImageUnifierJPanel a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" ImageUnifierJPanel a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" ImageUnifierJPanel a where
    jfieldOf object = object.commonStrings

instance (a ~ (ImageStrings.ImageStrings)) => JavaFieldOf.JFieldOf "imageStrings" ImageUnifierJPanel a where
    jfieldOf object = object.imageStrings

instance (a ~ (ImagesRatioUtil.ImagesRatioUtil)) => JavaFieldOf.JFieldOf "imagesRatioUtil" ImageUnifierJPanel a where
    jfieldOf object = object.imagesRatioUtil

instance (a ~ (ImageProcessorInput.ImageProcessorInput)) => JavaFieldOf.JFieldOf "imageProcessorInput" ImageUnifierJPanel a where
    jfieldOf object = object.imageProcessorInput

instance (a ~ (JavaArray (ImageIconUnique.ImageIconUnique))) => JavaFieldOf.JFieldOf "icon" ImageUnifierJPanel a where
    jfieldOf object = object.icon

instance (a ~ (ImageUnifierProperties.ImageUnifierProperties)) => JavaFieldOf.JFieldOf "imageUnifierProperties" ImageUnifierJPanel a where
    jfieldOf object = object.imageUnifierProperties

instance (a ~ (BufferedImage.BufferedImage)) => JavaFieldOf.JFieldOf "result" ImageUnifierJPanel a where
    jfieldOf object = object.result

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "isImageFillIn" ImageUnifierJPanel a where
    jfieldOf object = object.isImageFillIn

instance (a ~ (JTextField.JTextField)) => JavaFieldOf.JFieldOf "avgRatioJTextField" ImageUnifierJPanel a where
    jfieldOf object = object.avgRatioJTextField

instance (a ~ (JTextField.JTextField)) => JavaFieldOf.JFieldOf "cellHeightJTextField" ImageUnifierJPanel a where
    jfieldOf object = object.cellHeightJTextField

instance (a ~ (JTextField.JTextField)) => JavaFieldOf.JFieldOf "cellRatioJTextField" ImageUnifierJPanel a where
    jfieldOf object = object.cellRatioJTextField

instance (a ~ (JTextField.JTextField)) => JavaFieldOf.JFieldOf "cellWidthJTextField" ImageUnifierJPanel a where
    jfieldOf object = object.cellWidthJTextField

instance (a ~ (JTextField.JTextField)) => JavaFieldOf.JFieldOf "columnsJTextField" ImageUnifierJPanel a where
    jfieldOf object = object.columnsJTextField

instance (a ~ (JButton.JButton)) => JavaFieldOf.JFieldOf "downJButton" ImageUnifierJPanel a where
    jfieldOf object = object.downJButton

instance (a ~ (JButton.JButton)) => JavaFieldOf.JFieldOf "fudgeItJButton" ImageUnifierJPanel a where
    jfieldOf object = object.fudgeItJButton

instance (a ~ (JList.JList)) => JavaFieldOf.JFieldOf "imageJList" ImageUnifierJPanel a where
    jfieldOf object = object.imageJList

instance (a ~ (JButton.JButton)) => JavaFieldOf.JFieldOf "jButton1" ImageUnifierJPanel a where
    jfieldOf object = object.jButton1

instance (a ~ (JButton.JButton)) => JavaFieldOf.JFieldOf "jButton2" ImageUnifierJPanel a where
    jfieldOf object = object.jButton2

instance (a ~ (JButton.JButton)) => JavaFieldOf.JFieldOf "jButtonOrder" ImageUnifierJPanel a where
    jfieldOf object = object.jButtonOrder

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "jLabel1" ImageUnifierJPanel a where
    jfieldOf object = object.jLabel1

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "jLabel2" ImageUnifierJPanel a where
    jfieldOf object = object.jLabel2

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "jLabel3" ImageUnifierJPanel a where
    jfieldOf object = object.jLabel3

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "jLabel4" ImageUnifierJPanel a where
    jfieldOf object = object.jLabel4

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "jLabel5" ImageUnifierJPanel a where
    jfieldOf object = object.jLabel5

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "jLabel6" ImageUnifierJPanel a where
    jfieldOf object = object.jLabel6

instance (a ~ (JPanel.JPanel)) => JavaFieldOf.JFieldOf "jPanel1" ImageUnifierJPanel a where
    jfieldOf object = object.jPanel1

instance (a ~ (JScrollPane.JScrollPane)) => JavaFieldOf.JFieldOf "jScrollPane1" ImageUnifierJPanel a where
    jfieldOf object = object.jScrollPane1

instance (a ~ (JScrollPane.JScrollPane)) => JavaFieldOf.JFieldOf "jScrollPane2" ImageUnifierJPanel a where
    jfieldOf object = object.jScrollPane2

instance (a ~ (JTextField.JTextField)) => JavaFieldOf.JFieldOf "rowsJTextField" ImageUnifierJPanel a where
    jfieldOf object = object.rowsJTextField

instance (a ~ (JButton.JButton)) => JavaFieldOf.JFieldOf "upJButton" ImageUnifierJPanel a where
    jfieldOf object = object.upJButton

newRecord_ :: IO ImageUnifierJPanel
newRecord_ = do
    base <- JPanel.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    imageStrings <- newIORef javaNull
    imagesRatioUtil <- newIORef javaNull
    imageProcessorInput <- newIORef javaNull
    icon <- newIORef javaNull
    imageUnifierProperties <- newIORef javaNull
    result <- newIORef javaNull
    isImageFillIn <- newIORef False
    avgRatioJTextField <- newIORef javaNull
    cellHeightJTextField <- newIORef javaNull
    cellRatioJTextField <- newIORef javaNull
    cellWidthJTextField <- newIORef javaNull
    columnsJTextField <- newIORef javaNull
    downJButton <- newIORef javaNull
    fudgeItJButton <- newIORef javaNull
    imageJList <- newIORef javaNull
    jButton1 <- newIORef javaNull
    jButton2 <- newIORef javaNull
    jButtonOrder <- newIORef javaNull
    jLabel1 <- newIORef javaNull
    jLabel2 <- newIORef javaNull
    jLabel3 <- newIORef javaNull
    jLabel4 <- newIORef javaNull
    jLabel5 <- newIORef javaNull
    jLabel6 <- newIORef javaNull
    jPanel1 <- newIORef javaNull
    jScrollPane1 <- newIORef javaNull
    jScrollPane2 <- newIORef javaNull
    rowsJTextField <- newIORef javaNull
    upJButton <- newIORef javaNull
    let this = ImageUnifierJPanel header_ base logUtil commonStrings imageStrings imagesRatioUtil imageProcessorInput icon imageUnifierProperties result isImageFillIn avgRatioJTextField cellHeightJTextField cellRatioJTextField cellWidthJTextField columnsJTextField downJButton fudgeItJButton imageJList jButton1 jButton2 jButtonOrder jLabel1 jLabel2 jLabel3 jLabel4 jLabel5 jLabel6 jPanel1 jScrollPane1 jScrollPane2 rowsJTextField upJButton
    jregisterLevel header_ this
    ImageProcessorInputCompositeInterface.registerInterface_ header_
    jregisterMethod header_ "init" (\() -> init_impl this)
    jregisterMethod header_ "updateImage" (\() -> updateImage_j0_impl this)
    jregisterMethod header_ "updateImageWithFudgedImages" (\() -> updateImageWithFudgedImages_impl this)
    jregisterMethod header_ "updateImage_1" (\() -> updateImage_j1_impl this)
    jregisterMethod header_ "updateOnPropertiesChange" (\() -> updateOnPropertiesChange_impl this)
    jregisterMethod header_ "initComponents" (\() -> initComponents_impl this)
    jregisterMethod header_ "jButton2ActionPerformed" (\() -> jButton2ActionPerformed_impl this)
    jregisterMethod header_ "columnsJTextFieldKeyPressed" (\() -> columnsJTextFieldKeyPressed_impl this)
    jregisterMethod header_ "columnsJTextFieldKeyTyped" (\() -> columnsJTextFieldKeyTyped_impl this)
    jregisterMethod header_ "columnsJTextFieldPropertyChange" (\() -> columnsJTextFieldPropertyChange_impl this)
    jregisterMethod header_ "fudgeItJButtonActionPerformed" (\() -> fudgeItJButtonActionPerformed_impl this)
    jregisterMethod header_ "cellHeightJTextFieldActionPerformed" (\() -> cellHeightJTextFieldActionPerformed_impl this)
    jregisterMethod header_ "cellWidthJTextFieldActionPerformed" (\() -> cellWidthJTextFieldActionPerformed_impl this)
    jregisterMethod header_ "columnsJTextFieldActionPerformed" (\() -> columnsJTextFieldActionPerformed_impl this)
    jregisterMethod header_ "rowsJTextFieldActionPerformed" (\() -> rowsJTextFieldActionPerformed_impl this)
    jregisterMethod header_ "jButton1ActionPerformed" (\() -> jButton1ActionPerformed_impl this)
    jregisterMethod header_ "downJButtonActionPerformed" (\() -> downJButtonActionPerformed_impl this)
    jregisterMethod header_ "upJButtonActionPerformed" (\() -> upJButtonActionPerformed_impl this)
    jregisterMethod header_ "jButtonOrderActionPerformed" (\() -> jButtonOrderActionPerformed_impl this)
    jregisterMethod header_ "getImageProcessorInput" (\() -> getImageProcessorInput_impl this)
    jregisterMethod header_ "setImageProcessorInput" (\() -> setImageProcessorInput_impl this)
    pure this

initFields_ :: ImageUnifierJPanel -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    jset this.imageStrings =<< (ImageStrings.getInstance)
    jset this.imagesRatioUtil =<< (ImagesRatioUtil.getInstance)
    jset this.isImageFillIn (True)
    pure ()

new_1 :: ImageProcessorInput.ImageProcessorInput -> IO ImageUnifierJPanel
new_1 imageProcessorInput = do
    this <- newRecord_
    init_1 this imageProcessorInput
    pure this

init_1 :: ImageUnifierJPanel -> ImageProcessorInput.ImageProcessorInput -> IO ()
init_1 this imageProcessorInput = do
        JPanel.init_ this.base
        initFields_ this
        Control.Monad.void (ImageUnifierJPanel.initComponents this)
        Control.Monad.void (ImageUnifierJPanel.setImageProcessorInput this imageProcessorInput)
        pure ()


init :: (JavaObjectClass this_) => this_ -> IO (())
init object_ = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: ImageUnifierJPanel))) ()

init_super :: (JavaObjectClass this_) => this_ -> IO (())
init_super object_ = (init_impl (javaCast object_ :: ImageUnifierJPanel))

init_impl :: ImageUnifierJPanel -> IO (())
init_impl this = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this (jget ((jget (this).commonStrings)).iNIT) e)
            ) $ do
            imageProcessorInput <- (ImageUnifierJPanel.getImageProcessorInput this)
            bufferedImageArray <- (ImageProcessorInput.getBufferedImageArray imageProcessorInput)
            jset (this).icon ((jnewArray ((jlength bufferedImageArray)) javaNull))
            defaultListModel <- (DefaultListModel.new_)
            forM_ [0 .. (jlength bufferedImageArray) - 1] $ \index -> javaIteration (pure ()) $ do
                width <- (BufferedImage.getWidth ((jindex bufferedImageArray (index))))
                height <- (BufferedImage.getHeight ((jindex bufferedImageArray (index))))
                newWidth <- jpure (52)
                oldRatio <- jpure ((width / height))
                newHeight <- jpure ((Prelude.truncate (((Prelude.fromIntegral newWidth) / oldRatio))))
                iconBufferedImage <- (ImageUtil.createBufferedImage ((jio (ImageUtil.getInstance))) (jindex bufferedImageArray (index)) newWidth newHeight True)
                assignedValue <- (ImageIconUnique.new_2 iconBufferedImage index)
                jsetIndex ((jget (this).icon)) (index) (assignedValue)
                Control.Monad.void (DefaultListModel.addElement defaultListModel (jindex ((jget (this).icon)) (index)))
            Control.Monad.void (JList.setModel ((jget (this).imageJList)) defaultListModel)
            Control.Monad.void (ImageUnifierJPanel.updateOnPropertiesChange this)
        pure ()


updateImage_j0 :: (JavaObjectClass this_) => this_ -> IO (())
updateImage_j0 object_ = jmethod object_ "updateImage" (\() -> (updateImage_j0_impl (javaCast object_ :: ImageUnifierJPanel))) ()

updateImage_j0_super :: (JavaObjectClass this_) => this_ -> IO (())
updateImage_j0_super object_ = (updateImage_j0_impl (javaCast object_ :: ImageUnifierJPanel))

updateImage_j0_impl :: ImageUnifierJPanel -> IO (())
updateImage_j0_impl this = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this "updateImage" e)
            ) $ do
            bufferedImageArray <- (ImageProcessorInput.getBufferedImageArray ((jio (ImageUnifierJPanel.getImageProcessorInput this))))
            tempBufferedImageArray <- jpure ((jnewArray ((jlength bufferedImageArray)) javaNull))
            forM_ [0 .. (jlength bufferedImageArray) - 1] $ \index -> javaIteration (pure ()) $ do
                indexedImageIcon <- jpure ((javaCast (jio (JList.getElementAt ((jio (JList.getModel ((jget (this).imageJList))))) index)) :: ImageIconUnique.ImageIconUnique))
                bufferedImage <- (ImageUtil.createBufferedImage ((jio (ImageUtil.getInstance))) (jindex bufferedImageArray ((jio (ImageIconUnique.getId indexedImageIcon)))) (jio (ImageUnifierCell.getWidth ((jio (ImageUnifierProperties.getImageUnifierCell ((jget (this).imageUnifierProperties))))))) (jio (ImageUnifierCell.getHeight ((jio (ImageUnifierProperties.getImageUnifierCell ((jget (this).imageUnifierProperties))))))) False)
                jsetIndex tempBufferedImageArray (index) (bufferedImage)
            totalImages <- jpure (((jio (ImageUnifierProperties.getRows ((jget (this).imageUnifierProperties)))) * (jio (ImageUnifierProperties.getColumns ((jget (this).imageUnifierProperties))))))
            averageRatio <- (ImagesRatioUtil.getAverage ((jget (this).imagesRatioUtil)) tempBufferedImageArray totalImages)
            averageRatioString <- newIORef =<< jpure ((javaToString averageRatio))
            when ((Prelude.length (jget averageRatioString)) > 4) $ do
                jset averageRatioString ((Prelude.take ((4) - (0)) (Prelude.drop (0) (jget averageRatioString))))
            Control.Monad.void (JTextField.setText ((jget (this).avgRatioJTextField)) (jget averageRatioString))
            Control.Monad.void (JButton.setEnabled ((jget (this).fudgeItJButton)) False)
            when (Prelude.not (jio (ImagesRatioUtil.isEqual ((jget (this).imagesRatioUtil)) tempBufferedImageArray totalImages))) $ do
                when (jget (this).isImageFillIn) $ do
                    Control.Monad.void (JButton.setEnabled ((jget (this).fudgeItJButton)) True)
            Control.Monad.void (ImageUnifierJPanel.updateImage_j1 this tempBufferedImageArray)
        pure ()


updateImageWithFudgedImages :: (JavaObjectClass this_) => this_ -> IO (())
updateImageWithFudgedImages object_ = jmethod object_ "updateImageWithFudgedImages" (\() -> (updateImageWithFudgedImages_impl (javaCast object_ :: ImageUnifierJPanel))) ()

updateImageWithFudgedImages_super :: (JavaObjectClass this_) => this_ -> IO (())
updateImageWithFudgedImages_super object_ = (updateImageWithFudgedImages_impl (javaCast object_ :: ImageUnifierJPanel))

updateImageWithFudgedImages_impl :: ImageUnifierJPanel -> IO (())
updateImageWithFudgedImages_impl this = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this "updateImageWithFudgedImages" e)
            ) $ do
            bufferedImageArray <- (ImageProcessorInput.getBufferedImageArray ((jio (ImageUnifierJPanel.getImageProcessorInput this))))
            tempBufferedImageArray <- jpure ((jnewArray ((jlength bufferedImageArray)) javaNull))
            forM_ [0 .. (jlength bufferedImageArray) - 1] $ \index -> javaIteration (pure ()) $ do
                indexedImageIcon <- jpure ((javaCast (jio (JList.getElementAt ((jio (JList.getModel ((jget (this).imageJList))))) index)) :: ImageIconUnique.ImageIconUnique))
                bufferedImage <- (ImageUtil.createBufferedImage ((jio (ImageUtil.getInstance))) (jindex bufferedImageArray ((jio (ImageIconUnique.getId indexedImageIcon)))) (jio (ImageUnifierCell.getWidth ((jio (ImageUnifierProperties.getImageUnifierCell ((jget (this).imageUnifierProperties))))))) (jio (ImageUnifierCell.getHeight ((jio (ImageUnifierProperties.getImageUnifierCell ((jget (this).imageUnifierProperties))))))) False)
                jsetIndex tempBufferedImageArray (index) (bufferedImage)
            totalImages <- jpure (((jio (ImageUnifierProperties.getRows ((jget (this).imageUnifierProperties)))) * (jio (ImageUnifierProperties.getColumns ((jget (this).imageUnifierProperties))))))
            averageRatio <- (ImagesRatioUtil.getAverage ((jget (this).imagesRatioUtil)) tempBufferedImageArray totalImages)
            fudgedBufferedImageArray <- (ImagesRatioUtil.fudge_j3 ((jget this.imagesRatioUtil)) tempBufferedImageArray totalImages (averageRatio))
            Control.Monad.void (ImageUnifierJPanel.updateImage_j1 this fudgedBufferedImageArray)
        pure ()


updateImage_j1 :: (JavaObjectClass this_) => this_ -> JavaArray (BufferedImage.BufferedImage) -> IO (())
updateImage_j1 object_ a1 = jmethod object_ "updateImage_1" (\() -> (updateImage_j1_impl (javaCast object_ :: ImageUnifierJPanel))) () a1

updateImage_j1_super :: (JavaObjectClass this_) => this_ -> JavaArray (BufferedImage.BufferedImage) -> IO (())
updateImage_j1_super object_ a1 = (updateImage_j1_impl (javaCast object_ :: ImageUnifierJPanel)) a1

updateImage_j1_impl :: ImageUnifierJPanel -> JavaArray (BufferedImage.BufferedImage) -> IO (())
updateImage_j1_impl this tempBufferedImageArray = do
        assignedValue <- (ImageUnifierUtil.getImage ((jio (ImageUnifierUtil.getInstance))) tempBufferedImageArray (jget (this).imageUnifierProperties))
        jset (this).result (assignedValue)
        image <- (fmap (\value_ -> javaCast value_ :: Icon.Icon) (ImageIcon.new_1 (jget (this).result)))
        label <- (JLabel.new_1 image)
        Control.Monad.void (JScrollPane.add ((jio (JScrollPane.getViewport ((jget (this).jScrollPane2))))) label)
        Control.Monad.void (JPanel.updateUI this)
        pure ()

-- The Java overloads of updateImage by their parameter count
class JArity_ImageUnifierJPanel_updateImage f_ where
    updateImage :: f_
instance (JavaObjectClass this_, r_ ~ (())) => JArity_ImageUnifierJPanel_updateImage (this_ -> IO r_) where
    updateImage = updateImage_j0
instance (JavaObjectClass this_, a1 ~ (JavaArray (BufferedImage.BufferedImage)), r_ ~ (())) => JArity_ImageUnifierJPanel_updateImage (this_ -> a1 -> IO r_) where
    updateImage = updateImage_j1


updateOnPropertiesChange :: (JavaObjectClass this_) => this_ -> IO (())
updateOnPropertiesChange object_ = jmethod object_ "updateOnPropertiesChange" (\() -> (updateOnPropertiesChange_impl (javaCast object_ :: ImageUnifierJPanel))) ()

updateOnPropertiesChange_super :: (JavaObjectClass this_) => this_ -> IO (())
updateOnPropertiesChange_super object_ = (updateOnPropertiesChange_impl (javaCast object_ :: ImageUnifierJPanel))

updateOnPropertiesChange_impl :: ImageUnifierJPanel -> IO (())
updateOnPropertiesChange_impl this = do
        when (((((jio (JTextField.length ((jio (JTextField.getText ((jget (this).rowsJTextField))))))) > 0) && ((jio (JTextField.length ((jio (JTextField.getText ((jget (this).columnsJTextField))))))) > 0)) && ((jio (JTextField.length ((jio (JTextField.getText ((jget (this).cellWidthJTextField))))))) > 0)) && ((jio (JTextField.length ((jio (JTextField.getText ((jget (this).cellHeightJTextField))))))) > 0)) $ do
            assignedValue <- (ImageUnifierProperties.new_)
            jset (this).imageUnifierProperties (assignedValue)
            Control.Monad.void (ImageUnifierProperties.setRows ((jget (this).imageUnifierProperties)) (Prelude.fromIntegral ((jio (JTextField.getText ((jget (this).rowsJTextField))))) :: Int))
            Control.Monad.void (ImageUnifierProperties.setColumns ((jget (this).imageUnifierProperties)) (Prelude.fromIntegral ((jio (JTextField.getText ((jget (this).columnsJTextField))))) :: Int))
            imageUnifierCell <- (ImageUnifierCell.new_2 (Prelude.fromIntegral ((jio (JTextField.getText ((jget (this).cellWidthJTextField))))) :: Int) (Prelude.fromIntegral ((jio (JTextField.getText ((jget (this).cellHeightJTextField))))) :: Int))
            Control.Monad.void (ImageUnifierProperties.setImageUnifierCell ((jget (this).imageUnifierProperties)) imageUnifierCell)
            cellRatio <- jpure ((((Prelude.realToFrac (jnumericDouble (jio (ImageUnifierCell.getWidth imageUnifierCell)))) / (jio (ImageUnifierCell.getHeight imageUnifierCell)))))
            cellRatioString <- newIORef =<< jpure ((javaToString cellRatio))
            when ((Prelude.length (jget cellRatioString)) > 4) $ do
                jset cellRatioString ((Prelude.take ((4) - (0)) (Prelude.drop (0) (jget cellRatioString))))
            Control.Monad.void (JTextField.setText ((jget (this).cellRatioJTextField)) (jget cellRatioString))
            Control.Monad.void (ImageUnifierJPanel.updateImage_j0 this)
        pure ()


initComponents :: (JavaObjectClass this_) => this_ -> IO (())
initComponents object_ = jmethod object_ "initComponents" (\() -> (initComponents_impl (javaCast object_ :: ImageUnifierJPanel))) ()

initComponents_super :: (JavaObjectClass this_) => this_ -> IO (())
initComponents_super object_ = (initComponents_impl (javaCast object_ :: ImageUnifierJPanel))

initComponents_impl :: ImageUnifierJPanel -> IO (())
initComponents_impl this = do
        commonPhoneStrings <- (CommonPhoneStrings.getInstance)
        assignedValue <- (JScrollPane.new_)
        jset (this).jScrollPane1 (assignedValue)
        assignedValue <- (JList.new_)
        jset (this).imageJList (assignedValue)
        assignedValue <- (JScrollPane.new_)
        jset (this).jScrollPane2 (assignedValue)
        assignedValue <- (JPanel.new_)
        jset (this).jPanel1 (assignedValue)
        assignedValue <- (JButton.new_)
        jset (this).jButton1 (assignedValue)
        assignedValue <- (JButton.new_)
        jset (this).upJButton (assignedValue)
        assignedValue <- (JButton.new_)
        jset (this).downJButton (assignedValue)
        assignedValue <- (JButton.new_)
        jset (this).fudgeItJButton (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).jLabel2 (assignedValue)
        assignedValue <- (JTextField.new_)
        jset (this).columnsJTextField (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).jLabel1 (assignedValue)
        assignedValue <- (JTextField.new_)
        jset (this).rowsJTextField (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).jLabel3 (assignedValue)
        assignedValue <- (JTextField.new_)
        jset (this).cellWidthJTextField (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).jLabel4 (assignedValue)
        assignedValue <- (JTextField.new_)
        jset (this).cellHeightJTextField (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).jLabel5 (assignedValue)
        assignedValue <- (JTextField.new_)
        jset (this).cellRatioJTextField (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).jLabel6 (assignedValue)
        assignedValue <- (JTextField.new_)
        jset (this).avgRatioJTextField (assignedValue)
        assignedValue <- (JButton.new_)
        jset (this).jButton2 (assignedValue)
        assignedValue <- (JButton.new_)
        jset (this).jButtonOrder (assignedValue)
        Control.Monad.void (JPanel.setMinimumSize this (jio (Dimension.new_2 500 375)))
        Control.Monad.void (JPanel.setPreferredSize this (jio (Dimension.new_2 0 0)))
        Control.Monad.void (JList.setMinimumSize ((jget (this).imageJList)) (jio (Dimension.new_2 50 0)))
        Control.Monad.void (JScrollPane.setViewportView ((jget (this).jScrollPane1)) (jget (this).imageJList))
        Control.Monad.void (JButton.setText ((jget (this).jButton1)) "Save")
        Control.Monad.void (JButton.addActionListener ((jget (this).jButton1)) (jio (ActionListener.new_ >>= anonymousImageUnifierJPanel0_ this)))
        Control.Monad.void (JButton.setText ((jget (this).upJButton)) "Up")
        Control.Monad.void (JButton.addActionListener ((jget (this).upJButton)) (jio (ActionListener.new_ >>= anonymousImageUnifierJPanel1_ this)))
        Control.Monad.void (JButton.setText ((jget (this).downJButton)) "Down")
        Control.Monad.void (JButton.addActionListener ((jget (this).downJButton)) (jio (ActionListener.new_ >>= anonymousImageUnifierJPanel2_ this)))
        Control.Monad.void (JButton.setText ((jget (this).fudgeItJButton)) "Fudge It!")
        Control.Monad.void (JButton.addActionListener ((jget (this).fudgeItJButton)) (jio (ActionListener.new_ >>= anonymousImageUnifierJPanel3_ this)))
        Control.Monad.void (JLabel.setText ((jget (this).jLabel2)) "Columns:")
        Control.Monad.void (JTextField.setText ((jget (this).columnsJTextField)) (jget (commonPhoneStrings).tWO))
        Control.Monad.void (JTextField.addActionListener ((jget (this).columnsJTextField)) (jio (ActionListener.new_ >>= anonymousImageUnifierJPanel4_ this)))
        Control.Monad.void (JTextField.addPropertyChangeListener ((jget (this).columnsJTextField)) (jio (PropertyChangeListener.new_ >>= anonymousImageUnifierJPanel5_ this)))
        Control.Monad.void (JTextField.addKeyListener ((jget (this).columnsJTextField)) (jio (KeyAdapter.new_ >>= anonymousImageUnifierJPanel6_ this)))
        Control.Monad.void (JLabel.setText ((jget (this).jLabel1)) "Rows:")
        Control.Monad.void (JTextField.setText ((jget (this).rowsJTextField)) (jget (commonPhoneStrings).tWO))
        Control.Monad.void (JTextField.addActionListener ((jget (this).rowsJTextField)) (jio (ActionListener.new_ >>= anonymousImageUnifierJPanel7_ this)))
        Control.Monad.void (JLabel.setText ((jget (this).jLabel3)) "Cell Width:")
        Control.Monad.void (JTextField.setText ((jget (this).cellWidthJTextField)) "200")
        Control.Monad.void (JTextField.addActionListener ((jget (this).cellWidthJTextField)) (jio (ActionListener.new_ >>= anonymousImageUnifierJPanel8_ this)))
        Control.Monad.void (JLabel.setText ((jget (this).jLabel4)) "Cell Height:")
        Control.Monad.void (JTextField.setText ((jget (this).cellHeightJTextField)) "150")
        Control.Monad.void (JTextField.addActionListener ((jget (this).cellHeightJTextField)) (jio (ActionListener.new_ >>= anonymousImageUnifierJPanel9_ this)))
        Control.Monad.void (JLabel.setText ((jget (this).jLabel5)) "Cell Ratio:")
        Control.Monad.void (JTextField.setEditable ((jget (this).cellRatioJTextField)) False)
        Control.Monad.void (JLabel.setText ((jget (this).jLabel6)) "Avg Image Ratio:")
        Control.Monad.void (JTextField.setEditable ((jget (this).avgRatioJTextField)) False)
        Control.Monad.void (JButton.setText ((jget (this).jButton2)) (jget ((jget (this).commonStrings)).uPDATE))
        Control.Monad.void (JButton.addActionListener ((jget (this).jButton2)) (jio (ActionListener.new_ >>= anonymousImageUnifierJPanel10_ this)))
        Control.Monad.void (JButton.setText ((jget (this).jButtonOrder)) "Order")
        Control.Monad.void (JButton.addActionListener ((jget (this).jButtonOrder)) (jio (ActionListener.new_ >>= anonymousImageUnifierJPanel11_ this)))
        jPanel1Layout <- (GroupLayout.new_1 (jget (this).jPanel1))
        Control.Monad.void (JPanel.setLayout ((jget (this).jPanel1)) jPanel1Layout)
        Control.Monad.void (GroupLayout.setHorizontalGroup jPanel1Layout (jio (GroupLayout.addGroup ((jio (GroupLayout.createParallelGroup jPanel1Layout (jget (GroupLayout.alignment).lEADING)))) (jget (GroupLayout.alignment).tRAILING) (jio (GroupLayout.addContainerGap ((jio (GroupLayout.addGroup ((jio (GroupLayout.addContainerGap ((jio (GroupLayout.createSequentialGroup jPanel1Layout)))))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addGroup ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addGroup ((jio (GroupLayout.addGroup ((jio (GroupLayout.addComponent ((jio (GroupLayout.addGroup ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup jPanel1Layout (jget (GroupLayout.alignment).tRAILING)))) (jget this.jButton1) (GroupLayout.dEFAULT_SIZE) 151 (Prelude.maxBound :: Int16)))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.createSequentialGroup jPanel1Layout))) (jget this.upJButton) (GroupLayout.pREFERRED_SIZE) 71 (GroupLayout.pREFERRED_SIZE)))) (jget (LayoutStyle.componentPlacement).rELATED) 10 (Prelude.maxBound :: Int16)))) (jget this.downJButton) (GroupLayout.pREFERRED_SIZE) 70 (GroupLayout.pREFERRED_SIZE)))))) (jget this.fudgeItJButton) (jget (GroupLayout.alignment).lEADING) (GroupLayout.dEFAULT_SIZE) 151 (Prelude.maxBound :: Int16)))) (jget (GroupLayout.alignment).lEADING) (jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.createSequentialGroup jPanel1Layout))) (jget this.jLabel3)))) (jget (LayoutStyle.componentPlacement).rELATED) 99 (GroupLayout.pREFERRED_SIZE)))))) (jget (GroupLayout.alignment).lEADING) (jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.createSequentialGroup jPanel1Layout))) (jget this.jLabel4)))) (jget (LayoutStyle.componentPlacement).rELATED) 96 (GroupLayout.pREFERRED_SIZE)))))) (jget this.avgRatioJTextField) (jget (GroupLayout.alignment).lEADING) (GroupLayout.dEFAULT_SIZE) 151 (Prelude.maxBound :: Int16)))) (jget this.jLabel6) (jget (GroupLayout.alignment).lEADING) (GroupLayout.dEFAULT_SIZE) 151 (Prelude.maxBound :: Int16)))) (jget this.cellRatioJTextField) (jget (GroupLayout.alignment).lEADING) (GroupLayout.dEFAULT_SIZE) 151 (Prelude.maxBound :: Int16)))) (jget this.jLabel5) (jget (GroupLayout.alignment).lEADING) (GroupLayout.dEFAULT_SIZE) 151 (Prelude.maxBound :: Int16)))) (jget this.cellHeightJTextField) (jget (GroupLayout.alignment).lEADING) (GroupLayout.dEFAULT_SIZE) 151 (Prelude.maxBound :: Int16)))) (jget this.cellWidthJTextField) (jget (GroupLayout.alignment).lEADING) (GroupLayout.dEFAULT_SIZE) 151 (Prelude.maxBound :: Int16)))) (jget this.jButton2) (jget (GroupLayout.alignment).lEADING) (GroupLayout.dEFAULT_SIZE) 151 (Prelude.maxBound :: Int16)))) (jget (GroupLayout.alignment).lEADING) (jio (GroupLayout.addGroup ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addGroup ((jio (GroupLayout.createSequentialGroup jPanel1Layout))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup jPanel1Layout (jget (GroupLayout.alignment).lEADING)))) (jget this.jLabel2)))) (jget this.jLabel1)))))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jio (GroupLayout.addGroup ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup jPanel1Layout (jget (GroupLayout.alignment).lEADING)))) (jget this.rowsJTextField) (GroupLayout.dEFAULT_SIZE) 103 (Prelude.maxBound :: Int16)))) (jio (GroupLayout.addGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.createSequentialGroup jPanel1Layout))) (jget this.columnsJTextField) (GroupLayout.dEFAULT_SIZE) 102 (Prelude.maxBound :: Int16)))) 1 1 1))))))))) (jget this.jButtonOrder) (GroupLayout.dEFAULT_SIZE) 151 (Prelude.maxBound :: Int16)))))))))))
        Control.Monad.void (GroupLayout.setVerticalGroup jPanel1Layout (jio (GroupLayout.addGroup ((jio (GroupLayout.createParallelGroup jPanel1Layout (jget (GroupLayout.alignment).lEADING)))) (jio (GroupLayout.addGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addGroup ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addGroup ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addGroup ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addContainerGap ((jio (GroupLayout.createSequentialGroup jPanel1Layout)))))) (jget this.jButton1)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup jPanel1Layout (jget (GroupLayout.alignment).bASELINE)))) (jget this.upJButton)))) (jget this.downJButton)))))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.jButtonOrder)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.fudgeItJButton)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup jPanel1Layout (jget (GroupLayout.alignment).bASELINE)))) (jget this.jLabel2)))) (jget this.columnsJTextField) (GroupLayout.pREFERRED_SIZE) (GroupLayout.dEFAULT_SIZE) (GroupLayout.pREFERRED_SIZE)))))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup jPanel1Layout (jget (GroupLayout.alignment).bASELINE)))) (jget this.jLabel1)))) (jget this.rowsJTextField) (GroupLayout.pREFERRED_SIZE) (GroupLayout.dEFAULT_SIZE) (GroupLayout.pREFERRED_SIZE)))))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.jLabel3)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.cellWidthJTextField) (GroupLayout.pREFERRED_SIZE) (GroupLayout.dEFAULT_SIZE) (GroupLayout.pREFERRED_SIZE)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.jLabel4)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.cellHeightJTextField) (GroupLayout.pREFERRED_SIZE) (GroupLayout.dEFAULT_SIZE) (GroupLayout.pREFERRED_SIZE)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.jButton2)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.jLabel5)))) (jget (LayoutStyle.componentPlacement).rELATED) (GroupLayout.dEFAULT_SIZE) (Prelude.maxBound :: Int16)))) (jget this.cellRatioJTextField) (GroupLayout.pREFERRED_SIZE) (GroupLayout.dEFAULT_SIZE) (GroupLayout.pREFERRED_SIZE)))) 7 7 7))) (jget this.jLabel6)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.avgRatioJTextField) (GroupLayout.pREFERRED_SIZE) (GroupLayout.dEFAULT_SIZE) (GroupLayout.pREFERRED_SIZE)))) 66 66 66)))))
        layout <- (GroupLayout.new_1 this)
        Control.Monad.void (JPanel.setLayout this layout)
        Control.Monad.void (GroupLayout.setHorizontalGroup layout (jio (GroupLayout.addGroup ((jio (GroupLayout.createParallelGroup layout (jget (GroupLayout.alignment).lEADING)))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.createSequentialGroup layout))) (jget this.jScrollPane1) (GroupLayout.pREFERRED_SIZE) 84 (GroupLayout.pREFERRED_SIZE)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.jPanel1) (GroupLayout.pREFERRED_SIZE) (GroupLayout.dEFAULT_SIZE) (GroupLayout.pREFERRED_SIZE)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.jScrollPane2) (GroupLayout.dEFAULT_SIZE) 527 (Prelude.maxBound :: Int16))))))
        Control.Monad.void (GroupLayout.setVerticalGroup layout (jio (GroupLayout.addGroup ((jio (GroupLayout.createParallelGroup layout (jget (GroupLayout.alignment).lEADING)))) (jget (GroupLayout.alignment).tRAILING) (jio (GroupLayout.addContainerGap ((jio (GroupLayout.addGroup ((jio (GroupLayout.createSequentialGroup layout))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup layout (jget (GroupLayout.alignment).tRAILING)))) (jget this.jPanel1) (jget (GroupLayout.alignment).lEADING) 0 445 (Prelude.maxBound :: Int16)))) (jget this.jScrollPane2) (jget (GroupLayout.alignment).lEADING) (GroupLayout.dEFAULT_SIZE) 445 (Prelude.maxBound :: Int16)))) (jget this.jScrollPane1) (jget (GroupLayout.alignment).lEADING) (GroupLayout.dEFAULT_SIZE) 445 (Prelude.maxBound :: Int16)))))))))))
        pure ()


jButton2ActionPerformed :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
jButton2ActionPerformed object_ a1 = jmethod object_ "jButton2ActionPerformed" (\() -> (jButton2ActionPerformed_impl (javaCast object_ :: ImageUnifierJPanel))) () a1

jButton2ActionPerformed_super :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
jButton2ActionPerformed_super object_ a1 = (jButton2ActionPerformed_impl (javaCast object_ :: ImageUnifierJPanel)) a1

jButton2ActionPerformed_impl :: ImageUnifierJPanel -> ActionEvent.ActionEvent -> IO (())
jButton2ActionPerformed_impl this evt = do
        Control.Monad.void (ImageUnifierJPanel.updateOnPropertiesChange this)
        pure ()


columnsJTextFieldKeyPressed :: (JavaObjectClass this_) => this_ -> KeyEvent.KeyEvent -> IO (())
columnsJTextFieldKeyPressed object_ a1 = jmethod object_ "columnsJTextFieldKeyPressed" (\() -> (columnsJTextFieldKeyPressed_impl (javaCast object_ :: ImageUnifierJPanel))) () a1

columnsJTextFieldKeyPressed_super :: (JavaObjectClass this_) => this_ -> KeyEvent.KeyEvent -> IO (())
columnsJTextFieldKeyPressed_super object_ a1 = (columnsJTextFieldKeyPressed_impl (javaCast object_ :: ImageUnifierJPanel)) a1

columnsJTextFieldKeyPressed_impl :: ImageUnifierJPanel -> KeyEvent.KeyEvent -> IO (())
columnsJTextFieldKeyPressed_impl this evt = do
        pure ()


columnsJTextFieldKeyTyped :: (JavaObjectClass this_) => this_ -> KeyEvent.KeyEvent -> IO (())
columnsJTextFieldKeyTyped object_ a1 = jmethod object_ "columnsJTextFieldKeyTyped" (\() -> (columnsJTextFieldKeyTyped_impl (javaCast object_ :: ImageUnifierJPanel))) () a1

columnsJTextFieldKeyTyped_super :: (JavaObjectClass this_) => this_ -> KeyEvent.KeyEvent -> IO (())
columnsJTextFieldKeyTyped_super object_ a1 = (columnsJTextFieldKeyTyped_impl (javaCast object_ :: ImageUnifierJPanel)) a1

columnsJTextFieldKeyTyped_impl :: ImageUnifierJPanel -> KeyEvent.KeyEvent -> IO (())
columnsJTextFieldKeyTyped_impl this evt = do
        pure ()


columnsJTextFieldPropertyChange :: (JavaObjectClass this_) => this_ -> PropertyChangeEvent.PropertyChangeEvent -> IO (())
columnsJTextFieldPropertyChange object_ a1 = jmethod object_ "columnsJTextFieldPropertyChange" (\() -> (columnsJTextFieldPropertyChange_impl (javaCast object_ :: ImageUnifierJPanel))) () a1

columnsJTextFieldPropertyChange_super :: (JavaObjectClass this_) => this_ -> PropertyChangeEvent.PropertyChangeEvent -> IO (())
columnsJTextFieldPropertyChange_super object_ a1 = (columnsJTextFieldPropertyChange_impl (javaCast object_ :: ImageUnifierJPanel)) a1

columnsJTextFieldPropertyChange_impl :: ImageUnifierJPanel -> PropertyChangeEvent.PropertyChangeEvent -> IO (())
columnsJTextFieldPropertyChange_impl this evt = do
        pure ()


fudgeItJButtonActionPerformed :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
fudgeItJButtonActionPerformed object_ a1 = jmethod object_ "fudgeItJButtonActionPerformed" (\() -> (fudgeItJButtonActionPerformed_impl (javaCast object_ :: ImageUnifierJPanel))) () a1

fudgeItJButtonActionPerformed_super :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
fudgeItJButtonActionPerformed_super object_ a1 = (fudgeItJButtonActionPerformed_impl (javaCast object_ :: ImageUnifierJPanel)) a1

fudgeItJButtonActionPerformed_impl :: ImageUnifierJPanel -> ActionEvent.ActionEvent -> IO (())
fudgeItJButtonActionPerformed_impl this evt = do
        Control.Monad.void (ImageUnifierJPanel.updateImageWithFudgedImages this)
        pure ()


cellHeightJTextFieldActionPerformed :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
cellHeightJTextFieldActionPerformed object_ a1 = jmethod object_ "cellHeightJTextFieldActionPerformed" (\() -> (cellHeightJTextFieldActionPerformed_impl (javaCast object_ :: ImageUnifierJPanel))) () a1

cellHeightJTextFieldActionPerformed_super :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
cellHeightJTextFieldActionPerformed_super object_ a1 = (cellHeightJTextFieldActionPerformed_impl (javaCast object_ :: ImageUnifierJPanel)) a1

cellHeightJTextFieldActionPerformed_impl :: ImageUnifierJPanel -> ActionEvent.ActionEvent -> IO (())
cellHeightJTextFieldActionPerformed_impl this evt = do
        Control.Monad.void (ImageUnifierJPanel.updateOnPropertiesChange this)
        pure ()


cellWidthJTextFieldActionPerformed :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
cellWidthJTextFieldActionPerformed object_ a1 = jmethod object_ "cellWidthJTextFieldActionPerformed" (\() -> (cellWidthJTextFieldActionPerformed_impl (javaCast object_ :: ImageUnifierJPanel))) () a1

cellWidthJTextFieldActionPerformed_super :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
cellWidthJTextFieldActionPerformed_super object_ a1 = (cellWidthJTextFieldActionPerformed_impl (javaCast object_ :: ImageUnifierJPanel)) a1

cellWidthJTextFieldActionPerformed_impl :: ImageUnifierJPanel -> ActionEvent.ActionEvent -> IO (())
cellWidthJTextFieldActionPerformed_impl this evt = do
        Control.Monad.void (ImageUnifierJPanel.updateOnPropertiesChange this)
        pure ()


columnsJTextFieldActionPerformed :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
columnsJTextFieldActionPerformed object_ a1 = jmethod object_ "columnsJTextFieldActionPerformed" (\() -> (columnsJTextFieldActionPerformed_impl (javaCast object_ :: ImageUnifierJPanel))) () a1

columnsJTextFieldActionPerformed_super :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
columnsJTextFieldActionPerformed_super object_ a1 = (columnsJTextFieldActionPerformed_impl (javaCast object_ :: ImageUnifierJPanel)) a1

columnsJTextFieldActionPerformed_impl :: ImageUnifierJPanel -> ActionEvent.ActionEvent -> IO (())
columnsJTextFieldActionPerformed_impl this evt = do
        Control.Monad.void (ImageUnifierJPanel.updateOnPropertiesChange this)
        pure ()


rowsJTextFieldActionPerformed :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
rowsJTextFieldActionPerformed object_ a1 = jmethod object_ "rowsJTextFieldActionPerformed" (\() -> (rowsJTextFieldActionPerformed_impl (javaCast object_ :: ImageUnifierJPanel))) () a1

rowsJTextFieldActionPerformed_super :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
rowsJTextFieldActionPerformed_super object_ a1 = (rowsJTextFieldActionPerformed_impl (javaCast object_ :: ImageUnifierJPanel)) a1

rowsJTextFieldActionPerformed_impl :: ImageUnifierJPanel -> ActionEvent.ActionEvent -> IO (())
rowsJTextFieldActionPerformed_impl this evt = do
        Control.Monad.void (ImageUnifierJPanel.updateOnPropertiesChange this)
        pure ()


jButton1ActionPerformed :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
jButton1ActionPerformed object_ a1 = jmethod object_ "jButton1ActionPerformed" (\() -> (jButton1ActionPerformed_impl (javaCast object_ :: ImageUnifierJPanel))) () a1

jButton1ActionPerformed_super :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
jButton1ActionPerformed_super object_ a1 = (jButton1ActionPerformed_impl (javaCast object_ :: ImageUnifierJPanel)) a1

jButton1ActionPerformed_impl :: ImageUnifierJPanel -> ActionEvent.ActionEvent -> IO (())
jButton1ActionPerformed_impl this evt = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this "jButton1ActionPerformed" e)
            ) $ do
            fileArray <- (ImageProcessorInput.getFiles ((jget (this).imageProcessorInput)))
            file <- jpure ((jindex fileArray (0)))
            filePath <- newIORef =<< (File.getAbsolutePath file)
            extensionIndex <- jpure ((jstringIndexOf (jget filePath) (jget ((jget (this).imageStrings)).pNG_EXTENSION) 0))
            assignedValue <- (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) (Prelude.take ((extensionIndex) - (0)) (Prelude.drop (0) (jget filePath)))))) (jget ((jio (CommonSeps.getInstance))).uNDERSCORE)))) (Prelude.fromInteger (jnumericInteger (jio (ImageUnifierProperties.getColumns ((jget (this).imageUnifierProperties))))))))) "_By_"))) (Prelude.fromInteger (jnumericInteger (jio (ImageUnifierProperties.getRows ((jget (this).imageUnifierProperties))))))))) "_Unified"))) (jget ((jget (this).imageStrings)).pNG_EXTENSION)))))
            jset filePath (assignedValue)
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("New File Path: " ++ (jget filePath)) this (jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
            outputFile <- (File.new_1 (jget filePath))
            Control.Monad.void (ImagePersistanceUtil.saveWithBatik ((jio (ImagePersistanceUtil.getInstance))) (jio (FileWrapperUtil.wrapFile outputFile)) (jget (this).result))
        pure ()


downJButtonActionPerformed :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
downJButtonActionPerformed object_ a1 = jmethod object_ "downJButtonActionPerformed" (\() -> (downJButtonActionPerformed_impl (javaCast object_ :: ImageUnifierJPanel))) () a1

downJButtonActionPerformed_super :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
downJButtonActionPerformed_super object_ a1 = (downJButtonActionPerformed_impl (javaCast object_ :: ImageUnifierJPanel)) a1

downJButtonActionPerformed_impl :: ImageUnifierJPanel -> ActionEvent.ActionEvent -> IO (())
downJButtonActionPerformed_impl this evt = do
        index <- (JList.getSelectedIndex ((jget (this).imageJList)))
        defaultListModel <- jpure ((javaCast (jio (JList.getModel ((jget (this).imageJList)))) :: DefaultListModel.DefaultListModel))
        when ((index >= 0) && ((index + 1) < (jio (DefaultListModel.size defaultListModel)))) $ do
            indexedImageIcon <- jpure ((javaCast (jio (DefaultListModel.remove defaultListModel index)) :: ImageIconUnique.ImageIconUnique))
            Control.Monad.void (DefaultListModel.insertElementAt defaultListModel indexedImageIcon (index + 1))
            Control.Monad.void (JList.setSelectedIndex ((jget (this).imageJList)) (index + 1))
            Control.Monad.void (ImageUnifierJPanel.updateImage_j0 this)
        pure ()


upJButtonActionPerformed :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
upJButtonActionPerformed object_ a1 = jmethod object_ "upJButtonActionPerformed" (\() -> (upJButtonActionPerformed_impl (javaCast object_ :: ImageUnifierJPanel))) () a1

upJButtonActionPerformed_super :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
upJButtonActionPerformed_super object_ a1 = (upJButtonActionPerformed_impl (javaCast object_ :: ImageUnifierJPanel)) a1

upJButtonActionPerformed_impl :: ImageUnifierJPanel -> ActionEvent.ActionEvent -> IO (())
upJButtonActionPerformed_impl this evt = do
        index <- (JList.getSelectedIndex ((jget (this).imageJList)))
        when (index > 0) $ do
            defaultListModel <- jpure ((javaCast (jio (JList.getModel ((jget (this).imageJList)))) :: DefaultListModel.DefaultListModel))
            indexedImageIcon <- jpure ((javaCast (jio (DefaultListModel.remove defaultListModel index)) :: ImageIconUnique.ImageIconUnique))
            Control.Monad.void (DefaultListModel.insertElementAt defaultListModel indexedImageIcon (index - 1))
            Control.Monad.void (JList.setSelectedIndex ((jget (this).imageJList)) (index - 1))
            Control.Monad.void (ImageUnifierJPanel.updateImage_j0 this)
        pure ()


jButtonOrderActionPerformed :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
jButtonOrderActionPerformed object_ a1 = jmethod object_ "jButtonOrderActionPerformed" (\() -> (jButtonOrderActionPerformed_impl (javaCast object_ :: ImageUnifierJPanel))) () a1

jButtonOrderActionPerformed_super :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
jButtonOrderActionPerformed_super object_ a1 = (jButtonOrderActionPerformed_impl (javaCast object_ :: ImageUnifierJPanel)) a1

jButtonOrderActionPerformed_impl :: ImageUnifierJPanel -> ActionEvent.ActionEvent -> IO (())
jButtonOrderActionPerformed_impl this evt = do
        defaultListModel <- jpure ((javaCast (jio (JList.getModel ((jget (this).imageJList)))) :: DefaultListModel.DefaultListModel))
        size <- (DefaultListModel.size defaultListModel)
        last <- jpure ((size - 1))
        forM_ [last, last + (-1) .. 0] $ \index -> javaIteration (pure ()) $ do
            indexedImageIcon <- jpure ((javaCast (jio (DefaultListModel.remove defaultListModel last)) :: ImageIconUnique.ImageIconUnique))
            Control.Monad.void (DefaultListModel.insertElementAt defaultListModel indexedImageIcon (last - index))
        when (size > 0) $ do
            Control.Monad.void (JList.setSelectedIndex ((jget (this).imageJList)) 0)
            Control.Monad.void (ImageUnifierJPanel.updateImage_j0 this)
        pure ()


getImageProcessorInput :: (JavaObjectClass this_) => this_ -> IO (ImageProcessorInput.ImageProcessorInput)
getImageProcessorInput object_ = jmethod object_ "getImageProcessorInput" (\() -> (getImageProcessorInput_impl (javaCast object_ :: ImageUnifierJPanel))) ()

getImageProcessorInput_super :: (JavaObjectClass this_) => this_ -> IO (ImageProcessorInput.ImageProcessorInput)
getImageProcessorInput_super object_ = (getImageProcessorInput_impl (javaCast object_ :: ImageUnifierJPanel))

getImageProcessorInput_impl :: ImageUnifierJPanel -> IO (ImageProcessorInput.ImageProcessorInput)
getImageProcessorInput_impl this = do
        jpure ((jget (this).imageProcessorInput))


setImageProcessorInput :: (JavaObjectClass this_) => this_ -> ImageProcessorInput.ImageProcessorInput -> IO (())
setImageProcessorInput object_ a1 = jmethod object_ "setImageProcessorInput" (\() -> (setImageProcessorInput_impl (javaCast object_ :: ImageUnifierJPanel))) () a1

setImageProcessorInput_super :: (JavaObjectClass this_) => this_ -> ImageProcessorInput.ImageProcessorInput -> IO (())
setImageProcessorInput_super object_ a1 = (setImageProcessorInput_impl (javaCast object_ :: ImageUnifierJPanel)) a1

setImageProcessorInput_impl :: ImageUnifierJPanel -> ImageProcessorInput.ImageProcessorInput -> IO (())
setImageProcessorInput_impl this imageProcessorInput = do
        jset (this).imageProcessorInput (imageProcessorInput)
        Control.Monad.void (ImageUnifierJPanel.init this)
        pure ()


-- Java anonymous class new ActionListener() {...}
anonymousImageUnifierJPanel0_ (this :: ImageUnifierJPanel) (anonymous_ :: ActionListener.ActionListener) = do
    jregisterMethod (jheaderOf anonymous_) "actionPerformed" (\() -> anonymousImageUnifierJPanel0_actionPerformed this anonymous_)
    pure anonymous_

anonymousImageUnifierJPanel0_actionPerformed (this :: ImageUnifierJPanel) (anonymous_ :: ActionListener.ActionListener) (evt :: ActionEvent.ActionEvent) = ( do
                Control.Monad.void (ImageUnifierJPanel.jButton1ActionPerformed this evt)
                pure ()
 ) :: IO (())

-- Java anonymous class new ActionListener() {...}
anonymousImageUnifierJPanel1_ (this :: ImageUnifierJPanel) (anonymous_ :: ActionListener.ActionListener) = do
    jregisterMethod (jheaderOf anonymous_) "actionPerformed" (\() -> anonymousImageUnifierJPanel1_actionPerformed this anonymous_)
    pure anonymous_

anonymousImageUnifierJPanel1_actionPerformed (this :: ImageUnifierJPanel) (anonymous_ :: ActionListener.ActionListener) (evt :: ActionEvent.ActionEvent) = ( do
                Control.Monad.void (ImageUnifierJPanel.upJButtonActionPerformed this evt)
                pure ()
 ) :: IO (())

-- Java anonymous class new ActionListener() {...}
anonymousImageUnifierJPanel2_ (this :: ImageUnifierJPanel) (anonymous_ :: ActionListener.ActionListener) = do
    jregisterMethod (jheaderOf anonymous_) "actionPerformed" (\() -> anonymousImageUnifierJPanel2_actionPerformed this anonymous_)
    pure anonymous_

anonymousImageUnifierJPanel2_actionPerformed (this :: ImageUnifierJPanel) (anonymous_ :: ActionListener.ActionListener) (evt :: ActionEvent.ActionEvent) = ( do
                Control.Monad.void (ImageUnifierJPanel.downJButtonActionPerformed this evt)
                pure ()
 ) :: IO (())

-- Java anonymous class new ActionListener() {...}
anonymousImageUnifierJPanel3_ (this :: ImageUnifierJPanel) (anonymous_ :: ActionListener.ActionListener) = do
    jregisterMethod (jheaderOf anonymous_) "actionPerformed" (\() -> anonymousImageUnifierJPanel3_actionPerformed this anonymous_)
    pure anonymous_

anonymousImageUnifierJPanel3_actionPerformed (this :: ImageUnifierJPanel) (anonymous_ :: ActionListener.ActionListener) (evt :: ActionEvent.ActionEvent) = ( do
                Control.Monad.void (ImageUnifierJPanel.fudgeItJButtonActionPerformed this evt)
                pure ()
 ) :: IO (())

-- Java anonymous class new ActionListener() {...}
anonymousImageUnifierJPanel4_ (this :: ImageUnifierJPanel) (anonymous_ :: ActionListener.ActionListener) = do
    jregisterMethod (jheaderOf anonymous_) "actionPerformed" (\() -> anonymousImageUnifierJPanel4_actionPerformed this anonymous_)
    pure anonymous_

anonymousImageUnifierJPanel4_actionPerformed (this :: ImageUnifierJPanel) (anonymous_ :: ActionListener.ActionListener) (evt :: ActionEvent.ActionEvent) = ( do
                Control.Monad.void (ImageUnifierJPanel.columnsJTextFieldActionPerformed this evt)
                pure ()
 ) :: IO (())

-- Java anonymous class new PropertyChangeListener() {...}
anonymousImageUnifierJPanel5_ (this :: ImageUnifierJPanel) (anonymous_ :: PropertyChangeListener.PropertyChangeListener) = do
    jregisterMethod (jheaderOf anonymous_) "propertyChange" (\() -> anonymousImageUnifierJPanel5_propertyChange this anonymous_)
    pure anonymous_

anonymousImageUnifierJPanel5_propertyChange (this :: ImageUnifierJPanel) (anonymous_ :: PropertyChangeListener.PropertyChangeListener) (evt :: PropertyChangeEvent.PropertyChangeEvent) = ( do
                Control.Monad.void (ImageUnifierJPanel.columnsJTextFieldPropertyChange this evt)
                pure ()
 ) :: IO (())

-- Java anonymous class new KeyAdapter() {...}
anonymousImageUnifierJPanel6_ (this :: ImageUnifierJPanel) (anonymous_ :: KeyAdapter.KeyAdapter) = do
    jregisterMethod (jheaderOf anonymous_) "keyPressed" (\() -> anonymousImageUnifierJPanel6_keyPressed this anonymous_)
    jregisterMethod (jheaderOf anonymous_) "keyTyped" (\() -> anonymousImageUnifierJPanel6_keyTyped this anonymous_)
    pure anonymous_

anonymousImageUnifierJPanel6_keyPressed (this :: ImageUnifierJPanel) (anonymous_ :: KeyAdapter.KeyAdapter) (evt :: KeyEvent.KeyEvent) = ( do
                Control.Monad.void (ImageUnifierJPanel.columnsJTextFieldKeyPressed this evt)
                pure ()
 ) :: IO (())

anonymousImageUnifierJPanel6_keyTyped (this :: ImageUnifierJPanel) (anonymous_ :: KeyAdapter.KeyAdapter) (evt :: KeyEvent.KeyEvent) = ( do
                Control.Monad.void (ImageUnifierJPanel.columnsJTextFieldKeyTyped this evt)
                pure ()
 ) :: IO (())

-- Java anonymous class new ActionListener() {...}
anonymousImageUnifierJPanel7_ (this :: ImageUnifierJPanel) (anonymous_ :: ActionListener.ActionListener) = do
    jregisterMethod (jheaderOf anonymous_) "actionPerformed" (\() -> anonymousImageUnifierJPanel7_actionPerformed this anonymous_)
    pure anonymous_

anonymousImageUnifierJPanel7_actionPerformed (this :: ImageUnifierJPanel) (anonymous_ :: ActionListener.ActionListener) (evt :: ActionEvent.ActionEvent) = ( do
                Control.Monad.void (ImageUnifierJPanel.rowsJTextFieldActionPerformed this evt)
                pure ()
 ) :: IO (())

-- Java anonymous class new ActionListener() {...}
anonymousImageUnifierJPanel8_ (this :: ImageUnifierJPanel) (anonymous_ :: ActionListener.ActionListener) = do
    jregisterMethod (jheaderOf anonymous_) "actionPerformed" (\() -> anonymousImageUnifierJPanel8_actionPerformed this anonymous_)
    pure anonymous_

anonymousImageUnifierJPanel8_actionPerformed (this :: ImageUnifierJPanel) (anonymous_ :: ActionListener.ActionListener) (evt :: ActionEvent.ActionEvent) = ( do
                Control.Monad.void (ImageUnifierJPanel.cellWidthJTextFieldActionPerformed this evt)
                pure ()
 ) :: IO (())

-- Java anonymous class new ActionListener() {...}
anonymousImageUnifierJPanel9_ (this :: ImageUnifierJPanel) (anonymous_ :: ActionListener.ActionListener) = do
    jregisterMethod (jheaderOf anonymous_) "actionPerformed" (\() -> anonymousImageUnifierJPanel9_actionPerformed this anonymous_)
    pure anonymous_

anonymousImageUnifierJPanel9_actionPerformed (this :: ImageUnifierJPanel) (anonymous_ :: ActionListener.ActionListener) (evt :: ActionEvent.ActionEvent) = ( do
                Control.Monad.void (ImageUnifierJPanel.cellHeightJTextFieldActionPerformed this evt)
                pure ()
 ) :: IO (())

-- Java anonymous class new ActionListener() {...}
anonymousImageUnifierJPanel10_ (this :: ImageUnifierJPanel) (anonymous_ :: ActionListener.ActionListener) = do
    jregisterMethod (jheaderOf anonymous_) "actionPerformed" (\() -> anonymousImageUnifierJPanel10_actionPerformed this anonymous_)
    pure anonymous_

anonymousImageUnifierJPanel10_actionPerformed (this :: ImageUnifierJPanel) (anonymous_ :: ActionListener.ActionListener) (evt :: ActionEvent.ActionEvent) = ( do
                Control.Monad.void (ImageUnifierJPanel.jButton2ActionPerformed this evt)
                pure ()
 ) :: IO (())

-- Java anonymous class new ActionListener() {...}
anonymousImageUnifierJPanel11_ (this :: ImageUnifierJPanel) (anonymous_ :: ActionListener.ActionListener) = do
    jregisterMethod (jheaderOf anonymous_) "actionPerformed" (\() -> anonymousImageUnifierJPanel11_actionPerformed this anonymous_)
    pure anonymous_

anonymousImageUnifierJPanel11_actionPerformed (this :: ImageUnifierJPanel) (anonymous_ :: ActionListener.ActionListener) (evt :: ActionEvent.ActionEvent) = ( do
                Control.Monad.void (ImageUnifierJPanel.jButtonOrderActionPerformed this evt)
                pure ()
 ) :: IO (())

