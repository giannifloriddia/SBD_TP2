package util;

import model.Animal;
import model.Servico;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import java.io.ByteArrayInputStream;
import java.nio.charset.StandardCharsets;
import java.sql.Date;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

public class XMLImporter {

    public static ImportResult importFromXML(String xmlContent) throws Exception {
        DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
        DocumentBuilder builder = factory.newDocumentBuilder();

        Document doc = builder.parse(new ByteArrayInputStream(xmlContent.getBytes(StandardCharsets.UTF_8)));
        doc.getDocumentElement().normalize();

        ImportResult result = new ImportResult();

        Element fichaElement = (Element) doc.getElementsByTagName("FichaAnimal").item(0);
        if (fichaElement != null) {
            Animal animal = new Animal();

            animal.setIdAnimal(getIntValue(fichaElement, "ID"));
            animal.setNome(getTextValue(fichaElement, "Nome"));
            animal.setnTransponder(getTextValue(fichaElement, "Transponder"));
            animal.setEspecie(getTextValue(fichaElement, "Especie"));
            animal.setRaca(getTextValue(fichaElement, "Raca"));
            animal.setSexo(getTextValue(fichaElement, "Sexo"));

            String dataNasc = getTextValue(fichaElement, "DataNascimento");
            if (dataNasc != null && !dataNasc.equals("N/A")) {
                animal.setDataNascimento(Date.valueOf(dataNasc));
            }

            animal.setEstadoReprodutivo(getTextValue(fichaElement, "EstadoReprodutivo"));
            animal.setPeso(getFloatValue(fichaElement, "Peso"));
            animal.setNifCliente(getTextValue(fichaElement, "NIFCliente"));

            result.animal = animal;
        }

        NodeList servicosList = doc.getElementsByTagName("Servico");
        List<Servico> servicos = new ArrayList<>();

        for (int i = 0; i < servicosList.getLength(); i++) {
            Element servicoElement = (Element) servicosList.item(i);
            Servico servico = new Servico();

            String dataHoraStr = getTextValue(servicoElement, "DataHora");
            if (dataHoraStr != null && !dataHoraStr.equals("N/A")) {
                servico.setDataHora(Timestamp.valueOf(dataHoraStr));
            }

            servico.setLocalidadeClinica(getTextValue(servicoElement, "Localidade"));
            servico.setEstado(getTextValue(servicoElement, "Estado"));
            servico.setDescricao(getTextValue(servicoElement, "Descricao"));
            servico.setCusto(getFloatValue(servicoElement, "Custo"));
            servico.setVeterinarioEscalado(getIntValue(servicoElement, "VeterinarioEscalado"));

            String diaServicoStr = getTextValue(servicoElement, "DiaServico");
            if (diaServicoStr != null && !diaServicoStr.equals("N/A")) {
                servico.setDiaServico(Date.valueOf(diaServicoStr));
            }

            servico.setAvaliacao(getTextValue(servicoElement, "Avaliacao"));
            servico.setIdAnimal(result.animal.getIdAnimal());

            servicos.add(servico);
        }

        result.servicos = servicos;
        return result;
    }

    private static String getTextValue(Element element, String tagName) {
        NodeList nodeList = element.getElementsByTagName(tagName);
        if (nodeList != null && nodeList.getLength() > 0) {
            Element el = (Element) nodeList.item(0);
            String text = el.getTextContent();
            return (text != null && !text.equals("N/A")) ? text : null;
        }
        return null;
    }

    private static int getIntValue(Element element, String tagName) {
        String value = getTextValue(element, tagName);
        return (value != null) ? Integer.parseInt(value) : 0;
    }

    private static float getFloatValue(Element element, String tagName) {
        String value = getTextValue(element, tagName);
        return (value != null) ? Float.parseFloat(value) : 0.0f;
    }

    public static class ImportResult {
        public Animal animal;
        public List<Servico> servicos;
    }
}
