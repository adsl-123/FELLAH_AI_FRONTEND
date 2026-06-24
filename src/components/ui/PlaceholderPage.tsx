import { Box, Typography } from '@mui/material';

type PlaceholderPageProps = {
  title: string;
  description?: string;
};

export default function PlaceholderPage({ title, description }: PlaceholderPageProps) {
  return (
    <Box>
      <Typography variant="h4" fontWeight={700} mb={1}>
        {title}
      </Typography>
      {description ? (
        <Typography color="text.secondary">
          {description}
        </Typography>
      ) : null}
    </Box>
  );
}
