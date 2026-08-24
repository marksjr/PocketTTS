import re

def normalize_pt_br(text: str) -> str:
    """Basic text normalization for Brazilian Portuguese to improve TTS output."""
    replacements = {
        ' 10 ': ' dez ',
        ' 25 ': ' vinte e cinco ',
        ' 100 ': ' cem ',
        ' 1.500 ': ' mil e quinhentos ',
        ' 10.000 ': ' dez mil ',
        ' 10, ': ' dez, ',
        ' 25, ': ' vinte e cinco, ',
        ' 100, ': ' cem, ',
        ' 1.500, ': ' mil e quinhentos, ',
        ' 10.000, ': ' dez mil, ',
        ' 10. ': ' dez. ',
        ' 25. ': ' vinte e cinco. ',
        ' 100. ': ' cem. ',
        ' 1.500. ': ' mil e quinhentos. ',
        ' 10.000. ': ' dez mil. ',
        ' R$ ': ' reais ',
        ' US$ ': ' dólares ',
    }
    
    # Pad spaces to help matching
    text = ' ' + text + ' '
    
    for k, v in replacements.items():
        text = text.replace(k, v)
        
    # Replace abbreviations
    text = re.sub(r'\b(Sr\.)', 'Senhor', text)
    text = re.sub(r'\b(Sra\.)', 'Senhora', text)
    text = re.sub(r'\b(Dr\.)', 'Doutor', text)
    text = re.sub(r'\b(Dra\.)', 'Doutora', text)
    text = re.sub(r'\b(Prof\.)', 'Professor', text)
    text = re.sub(r'\b(Profa\.)', 'Professora', text)
    
    return text.strip()
